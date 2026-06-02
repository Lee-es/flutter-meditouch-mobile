import 'dart:convert';
import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:meditouch/data/network/api_service.dart';

/**
 * Dio 요청/응답/에러를 콘솔에 보기 좋게 출력해주는 Interceptor 입니다.
 *
 * - onRequest: 요청이 나가기 전에 HTTP 메서드, URL, 헤더, 쿼리파라미터, 바디를 출력합니다.
 * - onResponse: 응답을 받은 후 상태코드, 응답 바디를 출력합니다.
 * - onError: 에러가 발생했을 때 상태코드, 에러 응답 바디를 출력합니다.
 *
 * 개발/디버그 환경에서 네트워크 통신 내용을 눈으로 확인할 때 유용합니다.
 */
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String httpMethod = options.method;

    // 요청이 나가기 전에 HTTP 메서드와 전체 URL을 헤더 형태로 출력합니다.
    _printHeader(title: httpMethod, text: options.uri.toString());

    // 요청 헤더 목록을 한 줄씩 출력합니다.
    _printBody('Headers:');
    options.headers.forEach((String k, Object? v) => _printBody('\t$k: $v'));

    // 쿼리 파라미터가 있다면, key=value 형태로 모두 출력합니다.
    if (options.queryParameters.isNotEmpty) {
      _printBody('QueryParameters:');
      options.queryParameters.forEach(
        (String k, dynamic v) => _printBody('\t$k: $v'),
      );
    }

    // 요청 바디가 Json 타입이라면, JSON 문자열로 변환해서 출력합니다.
    if (options.data is Json) {
      _printBody('Body:');
      _printBody('\t${_getBody(options.data)}');
    }

    // 요청 로그의 끝을 표시하는 구분선(footer)을 출력합니다.
    _printFooter(title: httpMethod);

    return super.onRequest(options, handler);
  }

  /**
   * 서버에서 응답을 받았을 때 호출됩니다.
   *
   * - HTTP 메서드, 상태 코드, 상태 메시지, 요청 URL을 함께 출력합니다.
   * - 응답 데이터가 Json 또는 Iterable이면 사람이 읽기 좋은 형태로 출력합니다.
   */
  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final RequestOptions options = response.requestOptions;
    final String httpMethod = options.method;

    // 응답 상태 코드와 상태 메시지, 요청 URL을 헤더로 출력합니다.
    _printHeader(
      title: '$httpMethod ❱➤ ${response.statusCode} ${response.statusMessage}',
      text: options.uri.toString(),
      type: 1,
    );

    // 응답 데이터가 Json 또는 리스트/배열 형태라면, 내용을 보기 좋게 JSON 문자열로 출력합니다.
    if (response.data is Json || response.data is Iterable) {
      _printBody('Response:', type: 1);
      _printBody('\t${_getBody(response.data)}', type: 1);
    }
    _printFooter(title: httpMethod, type: 1);

    return super.onResponse(response, handler);
  }

  /**
   * 요청 중 에러가 발생했을 때 호출됩니다.
   *
   * - HTTP 메서드, 에러 상태 코드, 상태 메시지, 요청 URL을 출력합니다.
   * - 에러 응답 바디가 Json 또는 Iterable이면 pretty JSON 형태로 출력합니다.
   */
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final RequestOptions options = err.requestOptions;
    final String httpMethod = options.method;

    // 에러가 발생한 요청의 정보와 상태 코드를 헤더로 출력합니다.
    _printHeader(
      title:
          '$httpMethod ❱➤ ${err.response?.statusCode} ${err.response?.statusMessage}',
      text: options.uri.toString(),
      type: 2,
    );

    // 에러 응답에도 바디가 있다면, JSON 형태로 예쁘게 출력합니다.
    if (err.response?.data is Json || err.response?.data is Iterable) {
      _printBody('Response:', type: 2);
      _logPrint(_prettyJson(err.response?.data), type: 2);
    }

    _printFooter(title: httpMethod, type: 2);

    return super.onError(err, handler);
  }
}

/**
 * 실제로 developer.log를 호출해서 콘솔에 로그를 찍는 함수입니다.
 *
 * @param message 출력할 로그 메시지
 * @param type 로그 색상을 구분하기 위한 타입 (0: 기본/요청, 1: 응답, 2: 에러)
 *
 * 각 type에 따라 다른 ANSI 컬러 코드(노랑, 초록, 빨강)를 사용하여
 * 콘솔에서 로그를 한눈에 구분하기 쉽도록 합니다.
 */
void _logPrint(String message, {int type = 0}) {
  switch (type) {
    case 0:
      developer.log('\x1B[33m$message', name: 'Dio');
    case 1:
      developer.log('\x1B[32m$message', name: 'Dio');
    case 2:
      developer.log('\x1B[31m$message', name: 'Dio');
    default:
      developer.log(message, name: 'Dio');
  }
}

/**
 * 요청/응답/에러 로그의 시작 부분(헤더)을 출력합니다.
 *
 * 예: HTTP 메서드, 상태 코드, URL 등을 한 번에 보여줍니다.
 */
void _printHeader({String? title, String? text, int type = 0}) {
  _logPrint('╔╣ $title', type: type);
  _logPrint('║ $text', type: type);
}

/**
 * 로그의 본문 내용을 한 줄씩 출력하는 함수입니다.
 *
 * 헤더/바디/쿼리파라미터/응답 내용 등을 이 함수를 통해 출력합니다.
 */
void _printBody(String? content, {int type = 0}) {
  _logPrint('║ $content', type: type);
}

/**
 * 로그의 끝(footer)을 출력하는 함수입니다.
 *
 * 여러 요청 로그가 섞여 있을 때, 어디서 하나의 요청/응답 묶음이 끝났는지
 * 쉽게 구분할 수 있도록 도와줍니다.
 */
void _printFooter({String? title, int type = 0}) {
  _logPrint('╚═ END $title', type: type);
}

/**
 * Dio의 data 객체를 JSON 문자열로 변환하려고 시도하는 함수입니다.
 *
 * - jsonEncode가 성공하면 JSON 문자열을 반환하고,
 * - 예외가 발생하면 toString()으로 문자열로 변환하여 반환합니다.
 */
String? _getBody(dynamic data) {
  try {
    return jsonEncode(data);
  } catch (_) {
    return data.toString();
  }
}

/**
 * JSON 데이터를 보기 좋게 들여쓰기(Indent)를 적용한 문자열로 변환합니다.
 *
 * 디버깅 시 JSON 구조를 한눈에 보기 쉽게 만드는 용도로 사용합니다.
 * 변환에 실패하면 toString() 결과를 그대로 반환합니다.
 */
String _prettyJson(dynamic data) {
  try {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(data);
  } catch (_) {
    return data.toString();
  }
}
