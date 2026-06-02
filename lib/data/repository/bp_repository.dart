import 'package:meditouch/data/model/bp.dart';

abstract class BpRepository {
  Future<List<Bp>> loadLatestAndSync();
  Future<List<Bp>> loadMoreBefore();
  Future<List<Bp>> getLatestFromLocal({int limit});
  Future<List<Bp>> getWeekly();
  Future<List<Bp>> getMonthly();
  Future<String> create(Bp data);
  Future<String> updateMemo(Bp data);
  Future<String> syncMtmData();
  Future<void> deleteAll();
}
