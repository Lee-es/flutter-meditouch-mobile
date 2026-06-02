import 'dart:io';
import 'package:dio/dio.dart';

// TODO: Fastapi 로그인 인증 마무리 후 에러 처리 메세지 연동/구현 예정
/**
 * 네트워크 관련 오류를 하나의 형태로 묶어서 다루기 위한 예외 클래스입니다.
 *
 * - DioException, SocketException, FormatException 등 다양한 오류 타입을
 *   공통된 NetworkException으로 변환하여 상위 레이어에서 일관되게 처리할 수 있습니다.
 * - message: 사용자 또는 로그에 보여줄 오류 메시지
 * - statusCode: HTTP 상태 코드 (있을 경우)
 * - type: 오류의 종류를 구분하기 위한 enum 값(NetworkExceptionType)
 */
class NetworkException implements Exception {
  final String message;
  final int? statusCode;
  final NetworkExceptionType type;

  /**
   * NetworkException 기본 생성자입니다.
   *
   * @param message 사용자 또는 개발자에게 보여줄 오류 메시지
   * @param statusCode 서버에서 내려온 HTTP 상태 코드 (옵션)
   * @param type 오류 타입을 나타내는 NetworkExceptionType 값
   */
  const NetworkException({
    required this.message,
    this.statusCode,
    required this.type,
  });

  /**
   * 인증(로그인)이 필요한 상황에서 사용할 예외 생성 팩토리입니다.
   *
   * 예: 401 Unauthorized 응답을 받은 경우 등
   */
  factory NetworkException.unauthorizedException() {
    return const NetworkException(
      message: '인증이 필요합니다.',
      type: NetworkExceptionType.unauthorized,
    );
  }

  /**
   * 정의되지 않은 알 수 없는 오류를 표현할 때 사용하는 팩토리입니다.
   *
   * @param errorType 실제 발생한 오류의 타입(runtimeType)을 함께 메시지에 담습니다.
   */
  factory NetworkException.otherException(Type errorType) {
    return NetworkException(
      message: '알 수 없는 오류가 발생했습니다: $errorType',
      type: NetworkExceptionType.other,
    );
  }

  /**
   * JSON 파싱 오류, 형변환 오류 등 데이터 형식에 문제가 있을 때 사용하는 팩토리입니다.
   */
  factory NetworkException.formatException() {
    return const NetworkException(
      message: '데이터 형식 오류가 발생했습니다.',
      type: NetworkExceptionType.format,
    );
  }

  /**
   * 네트워크 연결이 불안정하거나, 인터넷이 끊긴 상황 등
   * 서버에 정상적으로 연결하지 못했을 때 사용하는 팩토리입니다.
   */
  factory NetworkException.connectionException() {
    return const NetworkException(
      message: '네트워크 연결이 불안정합니다.',
      type: NetworkExceptionType.connection,
    );
  }

  /**
   * 서버에서 응답은 받았지만, 비즈니스적으로 실패(예: 400, 500 등)했을 때 사용하는 팩토리입니다.
   *
   * @param statusCode HTTP 상태 코드
   * @param message 서버에서 내려준 에러 메시지 또는 기본 메시지
   */
  factory NetworkException.apiException({int? statusCode, String? message}) {
    return NetworkException(
      message: message ?? '서버 오류가 발생했습니다.',
      statusCode: statusCode,
      type: NetworkExceptionType.api,
    );
  }

  /**
   * DioException을 NetworkException으로 변환하는 정적 메서드입니다.
   *
   * - DioException.type에 따라 연결 오류, 타임아웃, 응답 오류 등을 구분합니다.
   * - badResponse의 경우, 서버에서 내려준 body 안의 메시지(JSON)를 우선적으로 확인합니다.
   * - SocketException, FormatException, TypeError 등도 함께 처리합니다.
   */
  static NetworkException fromDioException(DioException error) {
    // DioException의 type 값을 기준으로 어떤 종류의 네트워크 오류인지 분기 처리합니다.
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException.connectionException();

      case DioExceptionType.badResponse:
        // 서버에서 내려준 응답 본문(response.data) 안에 에러 메시지가 있는지 우선적으로 확인합니다.
        String? message;
        // 응답 바디를 Map 형태로 캐스팅한 뒤, 여러 키 이름 중에서 메시지를 찾아봅니다.
        try {
          final json = error.response?.data as Map;
          message ??= json['Message'] as String?;
          message ??= json['message'] as String?;
        } catch (_) {}
        // 위에서 JSON에서 메시지를 찾지 못했다면, DioException 자체의 message를 사용합니다.
        message ??= error.message;

        return NetworkException.apiException(
          statusCode: error.response?.statusCode,
          message: message,
        );

      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          // DioException 내부의 error가 SocketException인 경우, 네트워크 연결 문제로 판단합니다.
          return NetworkException.connectionException();
        } else if (error.error is FormatException || error.error is TypeError) {
          // 응답 데이터를 파싱하거나 형변환하는 과정에서 발생한 오류로 판단합니다.
          return NetworkException.formatException();
        }
    }
    return NetworkException.otherException(error.runtimeType);
  }

  /**
   * 다양한 타입의 오류(Object)를 받아서, 적절한 NetworkException으로 변환하는 헬퍼 메서드입니다.
   *
   * - 이미 NetworkException이면 그대로 반환합니다.
   * - SocketException이면 연결 오류로 변환합니다.
   * - FormatException, TypeError이면 형식 오류로 변환합니다.
   * - DioException이면 fromDioException을 통해 세부 분류합니다.
   * - 그 외에는 otherException으로 처리합니다.
   */
  static NetworkException getException(Object error) {
    // 이미 NetworkException 타입이면, 추가 변환 없이 그대로 반환합니다.
    if (error is NetworkException) {
      return error;
    } else if (error is SocketException) {
      // 소켓 오류는 보통 인터넷 연결 문제로 간주합니다.
      return NetworkException.connectionException();
    } else if (error is FormatException || error is TypeError) {
      // 데이터 파싱/형변환 과정에서 발생한 오류로 간주합니다.
      return NetworkException.formatException();
    } else if (error is DioException) {
      // Dio에서 발생한 예외는 fromDioException을 통해 세부적으로 NetworkException으로 변환합니다.
      return fromDioException(error);
    }
    return NetworkException.otherException(error.runtimeType);
  }

  /**
   * 예외 객체를 문자열로 표현할 때, message 값만 출력하도록 오버라이드합니다.
   *
   * print(e) 또는 로그에 남길 때 사람이 읽기 쉽도록 하기 위함입니다.
   */
  @override
  String toString() => message;
}

/**
 * NetworkException의 유형을 구분하기 위한 enum입니다.
 *
 * - unauthorized: 인증(로그인)이 필요한 상태 또는 인증 실패
 * - other: 정의되지 않은 기타 오류
 * - format: 데이터 파싱/형변환 문제
 * - connection: 네트워크 연결 문제 (인터넷 끊김, 타임아웃 등)
 * - api: 서버가 응답은 했지만, 비즈니스적으로 실패한 경우 (4xx, 5xx 등)
 */
enum NetworkExceptionType { unauthorized, other, format, connection, api }
