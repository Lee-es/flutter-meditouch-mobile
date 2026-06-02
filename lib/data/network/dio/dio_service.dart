import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/**
 * DioService
 * 앱 전체에서 공통으로 사용할 Dio 클라이언트 래퍼 클래스입니다.
 *
 * - DioForNative를 상속해서 Dio의 모든 기능을 그대로 사용할 수 있습니다.
 * - 내부에서 하나의 CancelToken을 공유하여, 한 번에 여러 요청을 취소할 수 있습니다.
 *   (예: 화면을 나갈 때, 로그아웃할 때, 더 이상 응답이 필요 없을 때 등)
 * - request / requestUri 메서드를 오버라이드하여,
 *   cancelToken을 따로 넘기지 않아도 기본 CancelToken이 자동으로 사용되도록 합니다.
 */
class DioService extends DioForNative {
  /**
   * DioService 생성자
   *
   * @param baseOptions Dio의 기본 설정값(BaseOptions)입니다. (옵션)
   * @param interceptors Dio에 추가할 Interceptor 목록입니다. (옵션)
   *
   * baseOptions는 baseUrl, 타임아웃, 기본 헤더와 같은 공통 설정을 묶어서 관리할 때 사용합니다.
   * interceptors는 로그 출력, 인증 토큰 추가, 에러 공통 처리 등을 할 때 사용합니다.
   */
  DioService([super.baseOptions, Iterable<Interceptor>? interceptors])
    : _cancelToken = CancelToken() {
    // 이 DioService 인스턴스에서 기본으로 사용할 공용 CancelToken입니다.
    // 별도의 CancelToken을 넘기지 않으면, 이 토큰이 자동으로 사용됩니다.
    if (interceptors != null) {
      this.interceptors.addAll(interceptors);
    }
  }

  final CancelToken _cancelToken;

  /**
   * 네트워크 요청을 취소하는 메서드입니다.
   *
   * @param cancelToken 취소할 대상이 되는 CancelToken (옵션)
   *
   * - cancelToken이 null이면, DioService 내부에서 관리하는 공용 CancelToken을 취소합니다.
   *   → 이 토큰으로 보낸 모든 요청이 한 번에 취소됩니다.
   * - cancelToken이 전달되면, 해당 토큰으로 보낸 요청만 선택적으로 취소할 수 있습니다.
   *
   * 화면 전환 시 더 이상 응답이 필요 없거나, 로그아웃 시 불필요한 요청을 모두 끊고 싶을 때 사용합니다.
   */
  void cancelRequests({CancelToken? cancelToken}) {
    // 공용 CancelToken을 취소합니다. 이 토큰을 사용하는 모든 요청이 한 번에 취소됩니다.
    if (cancelToken == null) {
      _cancelToken.cancel('Cancelled');
    } else {
      // 메서드 인자로 전달된 CancelToken만 취소합니다. 특정 요청만 골라서 취소할 때 사용합니다.
      cancelToken.cancel();
    }
  }

  /**
   * Dio의 request 메서드를 오버라이드한 버전입니다.
   *
   * - Dio의 원래 request 기능은 그대로 사용하면서,
   * - cancelToken이 전달되지 않은 경우 내부 공용 CancelToken을 자동으로 붙여 줍니다.
   *
   * 즉, 일반적으로는 cancelToken을 신경 쓰지 않고 사용해도 되며,
   * 특별히 개별 요청만 취소하고 싶을 때만 CancelToken을 새로 만들어 넘기면 됩니다.
   */
  @override
  Future<Response<T>> request<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    // 여기서 super.request를 호출하여 실제 HTTP 요청을 보냅니다.
    return super.request(
      path,
      data: data,
      queryParameters: queryParameters,
      // cancelToken이 null이면 공용 CancelToken(_cancelToken)을 사용하고,
      // null이 아니면 해당 CancelToken으로 이 요청만 개별적으로 관리합니다.
      cancelToken: cancelToken ?? _cancelToken,
      options: options,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /**
   * Dio의 requestUri 메서드를 오버라이드한 버전입니다.
   *
   * - Uri 객체(절대 경로 또는 상대 경로)를 직접 받아서 요청을 보낼 때 사용합니다.
   * - 이 메서드에서도 cancelToken이 없으면 공용 CancelToken이 자동으로 사용됩니다.
   */
  @override
  Future<Response<T>> requestUri<T>(
    Uri uri, {
    Object? data,
    CancelToken? cancelToken,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    // 여기서 super.requestUri를 호출하여 Uri 기반 HTTP 요청을 보냅니다.
    return super.requestUri(
      uri,
      data: data,
      // cancelToken이 주어지지 않으면 공용 CancelToken을 사용하여,
      // 여러 요청을 한 번에 취소할 수 있도록 동일한 토큰을 공유합니다.
      cancelToken: cancelToken ?? _cancelToken,
      options: options,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }
}
