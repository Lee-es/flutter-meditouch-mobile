// lib/data/database/bp_dao.dart

import 'package:drift/drift.dart';

import 'package:meditouch/config/config.dart';
import 'package:meditouch/data/database/app_database.dart';

part 'bp_dao.g.dart';

// - `select(bpRecords)`
//   → SELECT * FROM bp_records 와 같은 의미. (bpRecords 는 테이블 객체)
//
// - `..where((tbl) => tbl.measurementType.equals(203))`
//   → WHERE measurement_type = 203
//   → 여러 조건일 경우:
//     `..where((tbl) => tbl.userId.equals(userId) & tbl.measurementType.equals(203))`
//
// - `..orderBy([(tbl) => OrderingTerm.desc(tbl.dataDt)])`
//   → ORDER BY data_dt DESC  (최신 날짜 순으로 정렬)
// - `..limit(10)`
//   → LIMIT 10
//
// - 실행 메서드
//    `get()`              → Future<List<BpRecord>>  (여러 행)
//    `getSingle()`        → Future<BpRecord>       (결과가 정확히 1행이어야 함)
//    `getSingleOrNull()`  → Future<BpRecord?>      (없으면 null 반환. 안전하게 1행 가져올 때 사용)

@DriftAccessor(tables: [BpRecords])
class BpDao extends DatabaseAccessor<AppDatabase> with _$BpDaoMixin {
  BpDao(super.db);

  Future<List<BpRecord>> getLatestRows(int limit) {
    final query = (select(bpRecords)
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.dataDt)])
      ..limit(limit));

    return query.get();
  }

  Future<BpRecord?> getLastRowFromMtm() {
    final query = (select(bpRecords)
      ..where((tbl) => tbl.measurementType.equals(MEASUREMENT_TYPE.MTM.code))
      ..orderBy([(tbl) => OrderingTerm.desc(tbl.dataDt)])
      ..limit(1));
    return query.getSingleOrNull();
  }

  Future<void> upsertOne(BpRecordsCompanion companion) async {
    await into(bpRecords).insertOnConflictUpdate(companion);
  }

  Future<void> upsertMany(List<BpRecordsCompanion> companions) async {
    if (companions.isEmpty) {
      return;
    }

    await batch((batch) {
      for (final companion in companions) {
        batch.insert(bpRecords, companion, mode: InsertMode.insertOrReplace);
      }
    });
  }

  Future<void> deleteOverflowUntilMax(int max) async {
    // 1) 전체 개수 조회
    final countExp = bpRecords.dataDt.count();
    final countRow = await (selectOnly(
      bpRecords,
    )..addColumns([countExp])).getSingle();
    final total = countRow.read(countExp) ?? 0;

    if (total <= max) {
      // 이미 max 이하이므로 삭제할 필요 없음
      return;
    }

    final overflow = total - max;

    final oldestRows =
        await (select(bpRecords)
              ..orderBy([(tbl) => OrderingTerm.asc(tbl.dataDt)])
              ..limit(overflow))
            .get();

    if (oldestRows.isEmpty) return;

    final oldestKeys = oldestRows.map((row) => row.dataDt).toList();

    await (delete(bpRecords)..where((tbl) => tbl.dataDt.isIn(oldestKeys))).go();
  }

  Future<void> deleteAll() async{
    await bpRecords.deleteAll();
  }
}
