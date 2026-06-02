// lib/data/network/bp_remote_data_source_impl.dart

import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/data/model/request/memo_update_request.dart';
import 'package:meditouch/data/model/request/mtm_health_data_sync_request.dart';
import 'package:meditouch/data/model/response/api_response.dart';
import 'package:meditouch/data/network/network_exception.dart';

import 'package:meditouch/data/model/response/base_health_response.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/health_remote_data_source.dart';
import 'package:meditouch/core/utils/cast.dart';

class BpRemoteDataSourceImpl implements BpRemoteDataSource {
  final ApiService _apiService;

  // 실제 백엔드 라우팅 경로에 맞춰서 수정
  static const String _endpoint = '/api/v1/measurements/bp';

  BpRemoteDataSourceImpl(this._apiService);

  /// 시간 파라미터 없이 최근 데이터
  @override
  Future<List<Bp>> fetchInitial() async {
    try {
      final response = await _fetchApiResponse(
        url: '/get',
        queryParameters: const {},
      );
      return _extractBpList(response);
    } on NetworkException {
      return const <Bp>[];
    }
  }

  /// 특정 시점 이후 데이터
  @override
  Future<List<Bp>> fetchAfter({required DateTime from}) async {
    try {
      final query = <String, dynamic>{
        'data_dt': Cast.formatRemoteDateTime(from),
      };

      final response = await _fetchApiResponse(
        url: '/get-after',
        queryParameters: query,
      );
      return _extractBpList(response);
    } on NetworkException {
      return const <Bp>[];
    }
  }

  /// 특정 시점 이전 데이터
  @override
  Future<List<Bp>> fetchBefore({required DateTime to}) async {
    try {
      final query = <String, dynamic>{'data_dt': Cast.formatRemoteDateTime(to)};

      final response = await _fetchApiResponse(
        url: '/get-before',
        queryParameters: query,
      );
      return _extractBpList(response);
    } on NetworkException {
      return const <Bp>[];
    }
  }

  @override
  Future<List<Bp>> fetchWeekly() async {
    try {
      final response = await _fetchApiResponse(
        url: '/get-weekly',
        queryParameters: const {},
      );
      return _extractBpList(response);
    } on NetworkException {
      return const <Bp>[];
    }
  }

  @override
  Future<List<Bp>> fetchMonthly() async {
    try {
      final response = await _fetchApiResponse(
        url: '/get-monthly',
        queryParameters: const {},
      );
      return _extractBpList(response);
    } on NetworkException {
      return const <Bp>[];
    }
  }

  @override
  Future<ApiResponse<void>> create(Bp data) async {
    try {
      final apiResponse = await _apiService.postJson(
        '$_endpoint/create',
        data: data,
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
  Future<ApiResponse<void>> updateMemo(MemoUpdateRequest data) async {
    try {
      final apiResponse = await _apiService.putJson(
        '$_endpoint/update-memo',
        data: data,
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

  Future<ApiResponse<BaseHealthResponse<Bp>>> _fetchApiResponse({
    required final String url,
    Map<String, dynamic>? queryParameters,
  }) async {
    final apiResponse = await _apiService
        .getJson<ApiResponse<BaseHealthResponse<Bp>>>(
          _endpoint + url,
          queryParameters: queryParameters,
          requiresAuthToken: true,
          converter: (json) {
            return ApiResponse<BaseHealthResponse<Bp>>.fromJson(
              json as Map<String, dynamic>,
              (dataJson) => BaseHealthResponse<Bp>.fromJson(
                dataJson as Map<String, dynamic>,
                (bpJson) => Bp.fromJson(bpJson as Map<String, dynamic>),
              ),
            );
          },
        );

    return apiResponse;
  }

  List<Bp> _extractBpList(ApiResponse<BaseHealthResponse<Bp>> response) {
    final data = response.data;
    if (data == null || data.length == 0) {
      return const <Bp>[];
    }

    return data.result;
  }

  @override
  Future<ApiResponse<void>> syncMtm(MtmHealthDataSyncRequest data) async {
    try {
      final apiResponse = await _apiService.postJson(
        '/api/v1/mtm/bp/create',
        data: data,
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
