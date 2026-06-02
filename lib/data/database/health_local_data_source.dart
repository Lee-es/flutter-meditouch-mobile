import 'package:meditouch/data/model/bp.dart';

abstract class HealthLocalDataSource<T> {
  Future<List<T>> getLatest({int limit});
  Future<void> upsertMany(List<T> items);
  Future<void> deleteOverflowUntilMax(int max);
  Future<void> upsertOne(Bp item);
  Future<T?> getLastRowFromMtm();
  Future<void> deleteAll();
}

// 차후 추가되는 측정데이터에 따라서 해당 코드 베이스에 추가
abstract class BpLocalDataSource extends HealthLocalDataSource<Bp> {}
