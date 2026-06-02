import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:meditouch/config/config.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:meditouch/data/database/app_database.dart';

class DbFactory {
  const DbFactory();

  Future<AppDatabase> createAppDatabase({
    String dbName = Config.DB_NAME,
  }) async {
    final executor = await _openConnection(dbName: dbName);
    return AppDatabase(executor);
  }

  Future<QueryExecutor> _openConnection({required String dbName}) async {
    return LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final dbPath = p.join(dir.path, dbName);
      final file = File(dbPath);

      // NativeDatabase:
      // - 모바일 환경에서 sqlite3 를 사용하는 Drift 기본 구현체.
      return NativeDatabase(
        file,
        // 필요 시 로그 출력 등 옵션 추가 가능
        logStatements: false,
      );
    });
  }
}
