import 'package:drift/drift.dart';

import 'package:meditouch/data/database/bp_dao.dart';
part 'app_database.g.dart';

class BpRecords extends Table {
  DateTimeColumn get dataDt => dateTime()();

  IntColumn get high => integer()();

  IntColumn get low => integer()();

  IntColumn get pulse => integer()();

  TextColumn get memo => text().withDefault(const Constant(''))();

  IntColumn get measurementType => integer()();

  @override
  Set<Column> get primaryKey => {dataDt};
}

@DriftDatabase(tables: [BpRecords], daos: [BpDao])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      // v1 스키마 생성: BpRecords 테이블 생성
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      // 현재는 v1 초기 버전이므로 업그레이드 로직 없음.
    },
  );
}
