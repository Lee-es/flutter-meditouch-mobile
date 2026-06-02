import 'package:flutter/material.dart';
import 'package:meditouch/data/model/request/memo_update_request.dart';
import 'package:meditouch/data/model/request/mtm_health_data_sync_request.dart';
import 'package:meditouch/data/model/response/api_response.dart';

import 'package:meditouch/config/config.dart';
import 'package:meditouch/data/database/health_local_data_source.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/data/network/health_remote_data_source.dart';
import 'package:meditouch/data/repository/bp_repository.dart';

class BpRepositoryImpl implements BpRepository {
  final BpLocalDataSource _local;
  final BpRemoteDataSource _remote;

  BpRepositoryImpl({
    required BpLocalDataSource local,
    required BpRemoteDataSource remote,
  }) : _local = local,
       _remote = remote;

  @override
  Future<List<Bp>> loadLatestAndSync() async {
    final localList = await _local.getLatest(limit: Config.DB_LIMIT);

    if (localList.isEmpty) {
      debugPrint('[BpRepository] localList isEmpty');
      try {
        final remoteList = await _remote.fetchInitial();

        if (remoteList.isEmpty) {
          return const <Bp>[];
        }

        await _local.upsertMany(remoteList);
        await _local.deleteOverflowUntilMax(Config.DB_LIMIT);

        return _local.getLatest(limit: Config.DB_LIMIT);
      } catch (e, st) {
        debugPrint(
          '[BpRepository] loadLatestAndSync() initial fetch failed: $e\n$st',
        );
        return const <Bp>[];
      }
    }
    debugPrint('[BpRepository] localList NotEmpty');
    final lastDt = localList.first.dataDt;

    try {
      final remoteAfter = await _remote.fetchAfter(from: lastDt);

      if (remoteAfter.isEmpty) {
        debugPrint('[BpRepository] remote Empty');
        return localList;
      }

      await _local.upsertMany(remoteAfter);
      await _local.deleteOverflowUntilMax(Config.DB_LIMIT);

      return _local.getLatest(limit: Config.DB_LIMIT);
    } catch (e, st) {
      debugPrint(
        '[BpRepository] loadLatestAndSync() fetchAfter failed: $e\n$st',
      );
      return localList;
    }
  }

  @override
  Future<List<Bp>> loadMoreBefore() async {
    final localList = await _local.getLatest(limit: Config.DB_LIMIT);

    if (localList.isEmpty) {
      return loadLatestAndSync();
    }

    final oldestDt = localList.last.dataDt;

    try {
      final remoteBefore = await _remote.fetchBefore(to: oldestDt);

      if (remoteBefore.isEmpty) {
        return localList;
      }

      await _local.upsertMany(remoteBefore);
      await _local.deleteOverflowUntilMax(Config.DB_LIMIT);

      return _local.getLatest(limit: Config.DB_LIMIT);
    } catch (e, st) {
      debugPrint('[BpRepository] loadMoreBefore() fetchBefore failed: $e\n$st');
      return localList;
    }
  }

  @override
  Future<List<Bp>> getLatestFromLocal({int limit = Config.DB_LIMIT}) {
    return _local.getLatest(limit: limit);
  }

  @override
  Future<List<Bp>> getWeekly() {
    return _remote.fetchWeekly();
  }

  @override
  Future<List<Bp>> getMonthly() {
    return _remote.fetchMonthly();
  }

  @override
  Future<String> create(Bp data) async {
    _local.upsertOne(data);
    final response = await _remote.create(data);
    return response.message;
  }

  @override
  Future<String> updateMemo(Bp data) async {
    _local.upsertOne(data);
    final MemoUpdateRequest request = MemoUpdateRequest(
      dataDt: data.dataDt,
      memo: data.memo,
      healthDataType: HEALTH_DATA_TYPE.BP.code,
    );
    final ApiResponse response = await _remote.updateMemo(request);
    return response.message;
  }

  @override
  Future<String> syncMtmData() async {
    final bpLastData = await _local.getLastRowFromMtm();
    final DateTime endDateTime = DateTime.now();
    if (bpLastData != null) {
      final DateTime startDateTime = bpLastData.dataDt;
      final req = MtmHealthDataSyncRequest(
        startDateTime: startDateTime,
        endDateTime: endDateTime,
      );

      final ApiResponse response = await _remote.syncMtm(req);
      debugPrint('[BP MTM SYNC] sync response: $response');
      return response.message;
    } else {
      final DateTime startDateTime = DateTime(2000, 1, 1);
      final req = MtmHealthDataSyncRequest(
        startDateTime: startDateTime,
        endDateTime: endDateTime,
      );
      final ApiResponse response = await _remote.syncMtm(req);
      debugPrint('[BP MTM SYNC] sync response: $response');
      return response.message;
    }
  }

  @override
  Future<void> deleteAll() async {
    await _local.deleteAll();
  }
}
