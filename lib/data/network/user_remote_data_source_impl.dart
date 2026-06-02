import 'package:meditouch/data/model/response/api_response.dart';
import 'package:meditouch/data/model/response/user_response.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/network_exception.dart';
import 'package:meditouch/data/model/request/join_site_request.dart';
import 'package:meditouch/data/model/response/join_site_response.dart';
import 'package:meditouch/data/model/response/user_site_response.dart';

abstract class UserRemoteDataSource {
  Future<UserResponse> getUser();
  Future<ApiResponse<JoinSiteResponse>> joinSite({
    required JoinSiteRequest data,
  });
  Future<ApiResponse<void>> withdrawSite();
  Future<UserSiteResponse> getSite();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiService _apiService;
  static const String _endpoint = '/api/v1/auth';

  UserRemoteDataSourceImpl(this._apiService);

  @override
  Future<UserResponse> getUser() async {
    final response = await _getUserApiResponse();
    return _extractUserResponse(response);
  }

  Future<ApiResponse<UserResponse>> _getUserApiResponse({
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final apiResponse = await _apiService.getJson<ApiResponse<UserResponse>>(
        '$_endpoint/me',
        queryParameters: queryParameters,
        requiresAuthToken: true,
        converter: (json) {
          return ApiResponse<UserResponse>.fromJson(
            json as Map<String, dynamic>,
            (dataJson) =>
                UserResponse.fromJson(dataJson as Map<String, dynamic>),
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  UserResponse _extractUserResponse(ApiResponse<UserResponse> response) {
    if (response.status != 200) {
      throw Exception(
        'User API error: status=${response.status}, message=${response.message}',
      );
    }

    final data = response.data;

    if (data == null) {
      throw Exception('User API error: data null');
    }

    return data;
  }

  @override
  Future<ApiResponse<JoinSiteResponse>> joinSite({
    required JoinSiteRequest data,
  }) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/join/site',
        data: data,
        requiresAuthToken: true,
        converter: (json) {
          return ApiResponse<JoinSiteResponse>.fromJson(
            json as Map<String, dynamic>,
            (data) => JoinSiteResponse.fromJson(data as Map<String, dynamic>),
          );
        },
      );
      return apiResponse;
    } on NetworkException {
      return const ApiResponse(status: 500, message: '현재 서버가 불안정 합니다.');
    }
  }

  @override
  Future<ApiResponse<void>> withdrawSite() async {
    try {
      final apiResponse = await _apiService.deleteJson(
        '$_endpoint/withdraw/site',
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
  Future<UserSiteResponse> getSite() async {
    try {
      final apiResponse = await _apiService.getJson(
        '$_endpoint/me/site-info',
        requiresAuthToken: true,
        converter: (json) {
          return ApiResponse<UserSiteResponse>.fromJson(
            json as Map<String, dynamic>,
            (dataJson) =>
                UserSiteResponse.fromJson(dataJson as Map<String, dynamic>),
          );
        },
      );

      if (apiResponse.status != 200) {
        throw Exception(
          'User API error: status=${apiResponse.status}, message=${apiResponse.message}',
        );
      }

      final data = apiResponse.data;

      if (data == null) {
        throw Exception('UserSite API error: data null');
      }

      return data;
    } on NetworkException {
      throw Exception('UserSite API error: data null');
    }
  }
}
