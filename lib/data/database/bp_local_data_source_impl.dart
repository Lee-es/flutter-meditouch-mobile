import 'package:drift/drift.dart';

import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/data/database/app_database.dart';
import 'package:meditouch/data/database/bp_dao.dart';
import 'package:meditouch/data/database/health_local_data_source.dart';

class BpLocalDataSourceImpl implements BpLocalDataSource {
  /// Drift DAO (BpRecords 테이블 쿼리 담당)
  final BpDao _dao;

  BpLocalDataSourceImpl(this._dao);

  @override
  Future<List<Bp>> getLatest({int limit = 500}) async {
    final rows = await _dao.getLatestRows(limit);
    return rows.map(_rowToDomain).toList();
  }

  @override
  Future<void> upsertMany(List<Bp> items) async {
    if (items.isEmpty) return;

    final companions = items.map(_domainToCompanion).toList();
    await _dao.upsertMany(companions);
  }

  @override
  Future<void> upsertOne(Bp item) async {
    final companion = item.map(_domainToCompanion);
    await _dao.upsertOne(companion);
  }

  @override
  Future<void> deleteOverflowUntilMax(int max) {
    return _dao.deleteOverflowUntilMax(max);
  }

  Bp _rowToDomain(BpRecord row) {
    return Bp(
      dataDt: row.dataDt,
      high: row.high,
      low: row.low,
      pulse: row.pulse,
      memo: row.memo,
      measurementType: row.measurementType,
    );
  }

  BpRecordsCompanion _domainToCompanion(Bp bp) {
    return BpRecordsCompanion.insert(
      dataDt: bp.dataDt,
      high: bp.high,
      low: bp.low,
      pulse: bp.pulse,
      memo: Value(bp.memo),
      measurementType: bp.measurementType,
    );
  }

  @override
  Future<Bp?> getLastRowFromMtm() async {
    final row = await _dao.getLastRowFromMtm();
    return row != null ? _rowToDomain(row) : null;
  }

  @override
  Future<void> deleteAll() async {
    await _dao.deleteAll();
  }


}
