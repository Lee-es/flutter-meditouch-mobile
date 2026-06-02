import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditouch/data/database/app_database.dart';
import 'package:meditouch/data/database/bp_dao.dart';
import 'package:meditouch/data/database/bp_local_data_source_impl.dart';
import 'package:meditouch/data/model/bp.dart';

void main() {


  late AppDatabase db;
  late BpLocalDataSourceImpl local;
  late BpDao dao;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    dao = BpDao(db);
    local = BpLocalDataSourceImpl(dao);
  });

  tearDown(() async {
    await db.close();
  });

  test('upsertMany + getLatest 가 정상 동작하는지', () async {
    debugPrint('[DB TEST] upsertMany + getLatest 시작');

    final now = DateTime(2025, 1, 1, 10, 0, 0);

    final items = [
      Bp(
        dataDt: now,
        high: 120,
        low: 80,
        pulse: 70,
        memo: '첫 번째',
        measurementType: 1,
      ),
      Bp(
        dataDt: now.add(const Duration(minutes: 10)),
        high: 130,
        low: 85,
        pulse: 72,
        memo: '두 번째',
        measurementType: 1,
      ),
      Bp(
        dataDt: now.add(const Duration(minutes: 20)),
        high: 125,
        low: 82,
        pulse: 68,
        memo: '세 번째',
        measurementType: 1,
      ),
    ];

    // 1) upsertMany로 삽입
    await local.upsertMany(items);

    // 2) 최신 3개 조회
    final result = await local.getLatest(limit: 3);

    debugPrint('✅ [DB TEST] getLatest count = ${result.length}');
    for (final bp in result) {
      debugPrint(
          '  - ${bp.dataDt}  ${bp.high}/${bp.low}  pulse=${bp.pulse}  memo=${bp.memo}');
    }

    // 정렬 검증: dataDt DESC (세 번째가 가장 최신)
    expect(result.length, 3);
    expect(result.first.memo, '세 번째'); // 가장 최근
    expect(result.last.memo, '첫 번째'); // 가장 오래된
  });

  test('deleteOverflowUntilMax 가 가장 오래된 데이터를 삭제하는지', () async {
    debugPrint('🔍 [DB TEST] deleteOverflowUntilMax 시작');

    final base = DateTime(2025, 1, 1, 8, 0, 0);

    // 1) 7개 정도 데이터를 넣고
    final items = List.generate(7, (i) {
      return Bp(
        dataDt: base.add(Duration(minutes: i * 10)),
        high: 120 + i,
        low: 80 + i,
        pulse: 70 + i,
        memo: 'item-$i', // 0 ~ 6
        measurementType: 1,
      );
    });

    await local.upsertMany(items);

    // 2) max=5로 overflow 삭제
    await local.deleteOverflowUntilMax(5);

    // 3) 다시 최신 10개 정도 조회
    final result = await local.getLatest(limit: 10);

    debugPrint('✅ [DB TEST] after deleteOverflowUntilMax, count = ${result.length}');
    for (final bp in result) {
      debugPrint(
          '  - ${bp.dataDt}  ${bp.high}/${bp.low}  pulse=${bp.pulse}  memo=${bp.memo}');
    }

    // 기대:
    // - 총 7개 중 오래된 2개(item-0, item-1)가 삭제되고
    // - item-2 ~ item-6 까지만 남는다.
    expect(result.length, 5);
    final memos = result.map((e) => e.memo).toList();
    expect(memos.contains('item-0'), false);
    expect(memos.contains('item-1'), false);
    expect(memos.contains('item-2'), true);
    expect(memos.contains('item-6'), true);
  });

  test('upsertMany 가 같은 data_dt 를 가진 레코드를 업데이트하는지', () async {
    debugPrint('🔍 [DB TEST] upsertMany upsert 동작 테스트 시작');

    final dt = DateTime(2025, 1, 1, 9, 0, 0);


    await local.upsertMany([
      Bp(
        dataDt: dt,
        high: 120,
        low: 80,
        pulse: 70,
        memo: '원본',
        measurementType: 1,
      ),
    ]);


    await local.upsertMany([
      Bp(
        dataDt: dt,
        high: 140,
        low: 90,
        pulse: 75,
        memo: '업데이트됨',
        measurementType: 2,
      ),
    ]);

    final result = await local.getLatest(limit: 10);

    debugPrint('✅ [DB TEST] after upsert, count = ${result.length}');
    for (final bp in result) {
      debugPrint(
          '  - ${bp.dataDt}  ${bp.high}/${bp.low}  pulse=${bp.pulse}  memo=${bp.memo}  type=${bp.measurementType}');
    }

    expect(result.length, 1);
    final bp = result.single;
    expect(bp.high, 140);
    expect(bp.low, 90);
    expect(bp.pulse, 75);
    expect(bp.memo, '업데이트됨');
    expect(bp.measurementType, 2);
  });
}