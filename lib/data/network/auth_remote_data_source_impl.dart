import 'package:meditouch/data/model/request/at_refresh_request.dart';
import 'package:meditouch/data/model/request/join_request.dart';
import 'package:meditouch/data/model/request/sms_cert_number_request.dart';
import 'package:meditouch/data/model/response/api_response.dart';
import 'package:meditouch/data/model/response/at_refresh_response.dart';
import 'package:meditouch/data/model/response/signup_check_response.dart';
import 'package:meditouch/data/model/response/token_response.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/network_exception.dart';
import 'package:meditouch/data/model/request/login_oauth_request.dart';

abstract class AuthRemoteDataSource {
  Future<ApiResponse<SignupCheckResponse>> login({
    required LoginOauthRequest data,
  });
  Future<ApiResponse<void>> logout();
  Future<ApiResponse<TokenResponse>> join({required JoinRequest data});
  Future<ApiResponse<void>> withdraw();
  Future<ApiResponse<void>> sendCertNumber({
    required SmsCertNumberRequest data,
  });
  Future<ApiResponse<AtRefreshResponse>> refreshAt({
    required AtRefreshRequest data,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService _apiService;
  static const String _endpoint = '/api/v1/auth';

  AuthRemoteDataSourceImpl(this._apiService);

  @override
  Future<ApiResponse<TokenResponse>> join({required JoinRequest data}) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/join',
        data: data,
        requiresAuthToken: false,
        converter: (json) {
          return ApiResponse<TokenResponse>.fromJson(
            json as Map<String, dynamic>,
            (data) => TokenResponse.fromJson(data as Map<String, dynamic>),
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<SignupCheckResponse>> login({
    required LoginOauthRequest data,
  }) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/oauth/exchange',
        data: data,
        requiresAuthToken: false,
        converter: (json) {
          return ApiResponse<SignupCheckResponse>.fromJson(
            json as Map<String, dynamic>,
            (data) =>
                SignupCheckResponse.fromJson(data as Map<String, dynamic>),
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<void>> logout() async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/logout',
        data: null,
        requiresAuthToken: true,
        converter: (json) {
          return ApiResponse<void>.fromJson(
            json as Map<String, dynamic>,
            (_) {},
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<AtRefreshResponse>> refreshAt({
    required AtRefreshRequest data,
  }) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/at/refresh',
        data: data,
        requiresAuthToken: false,
        converter: (json) {
          return ApiResponse<AtRefreshResponse>.fromJson(
            json as Map<String, dynamic>,
            (data) => AtRefreshResponse.fromJson(data as Map<String, dynamic>),
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<void>> sendCertNumber({
    required SmsCertNumberRequest data,
  }) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/sms/cert-number',
        data: data,
        requiresAuthToken: false,
        converter: (json) {
          return ApiResponse<void>.fromJson(
            json as Map<String, dynamic>,
            (_) {},
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<void>> withdraw() async {
    try {
      final apiResponse = await _apiService.deleteJson(
        '$_endpoint/withdraw',
        requiresAuthToken: true,
        converter: (json) {
          return ApiResponse<void>.fromJson(
            json as Map<String, dynamic>,
            (_) {},
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }
}
