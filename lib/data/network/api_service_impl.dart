import 'package:dio/dio.dart';
import 'package:meditouch/core/utils/auth_storage.dart';
import 'package:meditouch/data/network/dio/token_interceptor.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/dio/dio_service.dart';
import 'package:meditouch/data/network/dio/logging_interceptor.dart';
import 'package:meditouch/data/network/network_exception.dart';


/**
 * ApiService의 실제 구현체입니다.
 * - getJson / postJson / putJson / deleteJson / postFormData 를 모두
 *   공통 request() 메서드로 모아서 처리합니다.
 *
 * 현재 버전은 Access Token / Refresh Token 등 인증 로직이 없는
 * (차후 AT/RT 기반 인증 구현 후, 별도 Interceptor와 함께 확장 예정)
 */
class ApiServiceImpl implements ApiService {
  /**
   * ApiServiceImpl 생성자입니다.
   *
   * @param baseUrl   이 서비스에서 사용할 기본 baseUrl (null이면 Config.baseUrl 사용)
   * @param timeout   요청 타임아웃 시간 (null이면 Config.timeout 사용)
   */
  ApiServiceImpl({
    String? baseUrl,
    Duration? timeout,
    required AuthStorage authStorage
  }): _baseUrl = baseUrl ?? Config.BASE_URL,
      _timeout = timeout ?? Config.TIME_OUT,
        _authStorage = authStorage;

  /// 이 ApiService가 사용할 baseUrl
  final String _baseUrl;

  /// 요청 타임아웃 시간
  final Duration _timeout;

  final AuthStorage _authStorage;

  /**
   * DioService 인스턴스를 lazy하게 생성하기 위한 필드입니다.
   *
   * - 처음에는 null이고,
   * - [dioService] getter가 처음 호출될 때 DioService를 생성해서 넣어줍니다.
   * - 이후에는 같은 인스턴스를 재사용합니다(싱글턴/캐시 느낌).
   */
  DioService? _dioService;

  /**
   * 실제 네트워크 요청을 담당하는 DioService getter 입니다.
   *
   * - BaseOptions에 baseUrl, timeout을 설정합니다.
   * - Config.enableLogRequestInfo 값이 true일 때만 LoggingInterceptor를 붙입니다.
   */
  DioService get dioService => _dioService ??= DioService(
    BaseOptions(
      baseUrl: _baseUrl,
      sendTimeout: _timeout,
      connectTimeout: _timeout,
      receiveTimeout: _timeout,
    ),
    [
      // Config에서 로그 출력 옵션이 true일 때만 LoggingInterceptor를 붙입니다.
      if (Config.ENABLE_LOG_REQUEST_INFO) LoggingInterceptor(),
      TokenInterceptor(authStorage: _authStorage),
    ],
  );

  /**
   * 공통 request 메서드입니다.
   *
   * - get/post/put/delete/form-data 등의 모든 요청이 이 메서드를 거쳐 갑니다.
   *
   * @param path              '/auth/auth', '/card/list' 같은 엔드포인트 경로
   * @param data              POST/PUT 등에서 사용되는 body 데이터 (Map, FormData 등)
   * @param queryParameters   쿼리 스트링 (?screen=1&size=20 등)
   * @param cancelToken       이 요청만 취소하고 싶을 때 사용 (없으면 공용 CancelToken 사용)
   * @param onSendProgress    업로드 진행률 콜백
   * @param onReceiveProgress 다운로드 진행률 콜백
   * @param method            'GET', 'POST', 'PUT', 'DELETE' 등 HTTP 메서드
   * @param contentType       JSON / multipart 등 Content-Type
   * @param converter         response.data를 T 타입으로 변환하는 함수
   *                           (예: (json) => UserModel.fromJson(json))
   * @param headers           개별 요청에서 추가/덮어쓰기 하고 싶은 헤더들
   *
   * @return 응답 데이터를 T 타입으로 반환합니다.
   *         converter가 있으면 converter 결과를, 없으면 response.data를 T로 캐스팅합니다.
   *
   * @throws NetworkException DioException 및 기타 예외를 NetworkException으로 변환하여 던집니다.
   */
  Future<T> request<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    required String method,
    required String contentType,
    Converter<T>? converter,
    Map<String, dynamic>? headers,
        bool requiresAuthToken = false,
  }) async {
    try {
      // 1) 기본 헤더 + 추가 헤더 머징
      final Map<String, dynamic> finalHeaders = {
        'Accept': 'application/json',
        'Content-Type': 'application/json; charset=utf-8',
        // 추가로 넘긴 headers로 덮어쓰기
        ...?headers,
      };

      // 2) DioService를 통해 실제 HTTP 요청 전송
      final Response response = await dioService.request(
        path,
        data: data,
        options: Options(
          method: method,
          contentType: contentType,
          headers: finalHeaders,
          extra: {
            'requiresAuthToken': requiresAuthToken, // ✅ 여기서 인터셉터로 전달
          },
          // HTTP 200~599 까지는 예외를 던지지 않고 항상 Response로 반환한다.
          // (4xx/5xx 도 body 안의 status/message 를 ApiResponse로 파싱해서 사용하기 위함)
          validateStatus: (status) => status != null && status < 600,
        ),
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      );

      if (converter != null) {
        return converter.call(response.data);
      }
      return response.data as T;
    } on DioException catch (e) {
      // Dio에서 발생한 예외는 NetworkException.fromDioException으로 통일 변환
      throw NetworkException.fromDioException(e);
    } catch (error) {
      // 그 외 예외(파싱 에러 등)는 NetworkException.getException으로 변환
      throw NetworkException.getException(error);
    }
  }

  /**
   * 진행 중인 네트워크 요청을 취소합니다.
   *
   * - [cancelToken]이 null이면 DioService 내부 공용 CancelToken을 취소합니다.
   * - [cancelToken]을 넘기면 그 토큰으로 보낸 요청만 선택적으로 취소할 수 있습니다.
   */
  @override
  void cancelRequests({CancelToken? cancelToken}) =>
      dioService.cancelRequests(cancelToken: cancelToken);

  /**
   * HTTP DELETE + JSON 응답용 메서드입니다.
   *
   * @param path            엔드포인트 경로
   * @param queryParameters 쿼리 파라미터
   * @param converter       응답 데이터를 T로 변환하는 함수
   */
  @override
  Future<T> deleteJson<T>(
    String path, {
    Json? queryParameters,
    bool requiresAuthToken = false,
    Converter<T>? converter,
  }) => request(
    path,
    method: 'DELETE',
    contentType: Headers.jsonContentType,
    queryParameters: queryParameters,
    converter: converter,
    requiresAuthToken: requiresAuthToken,
  );

  /**
   * HTTP GET + JSON 응답용 메서드입니다.
   *
   * @param path            엔드포인트 경로
   * @param queryParameters 쿼리 파라미터
   * @param converter       응답 데이터를 T로 변환하는 함수
   * @param headers         GET 요청에만 추가로 넣고 싶은 헤더 (예: 캐시 컨트롤 등)
   */
  @override
  Future<T> getJson<T>(
    String path, {
    Json? queryParameters,
    bool requiresAuthToken = false,
    Converter<T>? converter,
    Map<String, String>? headers,
  }) => request(
    path,
    method: 'GET',
    contentType: Headers.jsonContentType,
    queryParameters: queryParameters,
    converter: converter,
    // Map<String, String> → Map<String, dynamic> 으로 캐스팅
    headers: headers?.cast<String, dynamic>(),
    requiresAuthToken: requiresAuthToken,
  );

  /**
   * HTTP PUT + JSON 응답용 메서드입니다.
   *
   * @param path            엔드포인트 경로
   * @param data            요청 바디 데이터
   * @param queryParameters 쿼리 파라미터
   * @param converter       응답 데이터를 T로 변환하는 함수
   */
  @override
  Future<T> putJson<T>(
    String path, {
    Object? data,
    Json? queryParameters,
    bool requiresAuthToken = false,
    Converter<T>? converter,
  }) => request(
    path,
    method: 'PUT',
    contentType: Headers.jsonContentType,
    data: data,
    queryParameters: queryParameters,
    converter: converter,
    requiresAuthToken: requiresAuthToken,
  );

  /**
   * HTTP POST + JSON 응답용 메서드입니다.
   *
   * @param path            엔드포인트 경로
   * @param data            요청 바디 데이터 (필수)
   * @param queryParameters 쿼리 파라미터
   * @param converter       응답 데이터를 T로 변환하는 함수
   * @param headers         POST 요청에 추가로 넣고 싶은 헤더
   */
  @override
  Future<T> postJson<T>(
    String path, {
    required Object? data,
    Json? queryParameters,
    bool requiresAuthToken = false,
    Converter<T>? converter,
    Map<String, dynamic>? headers,
  }) => request(
    path,
    method: 'POST',
    contentType: Headers.jsonContentType,
    data: data,
    queryParameters: queryParameters,
    converter: converter,
    headers: headers,
    requiresAuthToken: requiresAuthToken,
  );

  /**
   * HTTP POST + multipart/form-data (파일 업로드 등) 응답용 메서드입니다.
   *
   * @param path            엔드포인트 경로
   * @param data            multipart/form-data 형식의 FormData (필수)
   * @param queryParameters 쿼리 파라미터
   * @param converter       응답 데이터를 T로 변환하는 함수
   */
  @override
  Future<T> postFormData<T>(
    String path, {
    required FormData data,
    Json? queryParameters,
    bool requiresAuthToken = false,
    Converter<T>? converter,
  }) => request(
    path,
    method: 'POST',
    contentType: Headers.multipartFormDataContentType,
    data: data,
    queryParameters: queryParameters,
    converter: converter,
    requiresAuthToken: requiresAuthToken,
  );
}
