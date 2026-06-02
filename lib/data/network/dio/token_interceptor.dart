import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:meditouch/auth/auth_controller.dart';
import 'package:meditouch/core/utils/auth_storage.dart';

class TokenInterceptor extends Interceptor {
  TokenInterceptor({required AuthStorage authStorage})
      : _authStorage = authStorage;

  final AuthStorage _authStorage;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final requiresAuth = options.extra['requiresAuthToken'] == true;
    if (!requiresAuth) {
      return handler.next(options);
    }

    final at = await _authStorage.getAccessToken();

    if (at != null && at.isNotEmpty) {
      debugPrint('======== Authorization 헤더 추가 =========');
      options.headers['Authorization'] = 'Bearer $at';
    } else {
      debugPrint('======== AT 없음, 헤더 추가 안 함 =========');
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    final statusCode = err.response?.statusCode;
    final requiresAuth =
        err.requestOptions.extra['requiresAuthToken'] == true;
    if (requiresAuth && statusCode == 401) {
      AuthEvents.onUnauthorizedFromApi?.call();
    }
    return handler.next(err);
  }
}