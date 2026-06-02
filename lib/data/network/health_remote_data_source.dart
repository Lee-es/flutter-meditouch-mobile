import 'package:meditouch/data/model/request/memo_update_request.dart';
import 'package:meditouch/data/model/request/mtm_health_data_sync_request.dart';
import 'package:meditouch/data/model/response/api_response.dart';

import 'package:meditouch/data/model/bp.dart';

abstract class HealthRemoteDataSource<T> {
  Future<List<T>> fetchInitial();
  Future<List<T>> fetchAfter({required DateTime from});
  Future<List<T>> fetchBefore({required DateTime to});
  Future<List<T>> fetchWeekly();
  Future<List<T>> fetchMonthly();
  Future<ApiResponse<void>> create(T data);
  Future<ApiResponse<void>> updateMemo(MemoUpdateRequest data);
  Future<ApiResponse<void>> syncMtm(MtmHealthDataSyncRequest data);
}

// 차후 추가되는 측정데이터에 따라서 해당 코드 베이스에 추가
abstract class BpRemoteDataSource extends HealthRemoteDataSource<Bp> {}
