// test/bp_remote_real_smoke_test.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/data/model/bp.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/bp_remote_data_source_impl.dart';

void main() {


  test('REAL API - BpRemoteDataSourceImpl  test', () async {
    debugPrint('[BP REAL TEST] 시작');

    // 1) 실제 ApiService 생성
    //    ApiService.create() 안에서 baseUrl이 dev 서버로 설정되어 있어야 한다.


    // 2) BpRemoteDataSourceImpl 생성
    final remote = ServiceLocator().bpRemoteDataSource;

    // 3) 초기 조회 호출
    late List<Bp> initial;
    try {
      initial = await remote.fetchInitial();
    } catch (e, st) {
      debugPrint('[BP REAL TEST] fetchInitial() 예외: $e');
      debugPrint('$st');
      fail('fetchInitial() 에서 예외 발생: $e');
    }

    debugPrint('[BP REAL TEST] fetchInitial() count = ${initial.length}');

    printBpList(initial);



    // try {
    //   final from = DateTime(2020,10,1,12,10);
    //   debugPrint('[BP REAL TEST] fetchAfter(from: $from) 호출');
    //   initial = await  remote.fetchAfter(from: from);
    // } catch (e, st) {
    //   debugPrint('[BP REAL TEST] fetchInitial() 예외: $e');
    //   debugPrint('$st');
    //   fail('fetchInitial() 에서 예외 발생: $e');
    // }
    //
    // debugPrint('[BP REAL TEST] fetchAfter() count = ${initial.length}');
    // printBpList(initial);
    //
    // try {
    //   final to = DateTime(2025,12,2,14,10);
    //   debugPrint('[BP REAL TEST] fetchBefore(from: $to) 호출');
    //   initial = await  remote.fetchBefore(to: to);
    // } catch (e, st) {
    //   debugPrint('[BP REAL TEST] fetchBefore() 예외: $e');
    //   debugPrint('$st');
    //   fail('fetchBefore() 에서 예외 발생: $e');
    // }
    //
    // debugPrint('[BP REAL TEST] fetchBefore() count = ${initial.length}');
    // printBpList(initial);


    if (initial.isNotEmpty) {
      final from = initial.first.dataDt;
      debugPrint('[BP REAL TEST] fetchBefore(from: $from) 호출');

      try {
        final afterList = await remote.fetchAfter(from: from);
        debugPrint(
          '[BP REAL TEST] fetchAfter() count = ${afterList.length}',
        );
      } catch (e, st) {
        debugPrint(' [BP REAL TEST] fetchAfter() 예외: $e');
        debugPrint('$st');
      }
    }


    if (initial.isNotEmpty) {
      final to = initial.last.dataDt;
      debugPrint('[BP REAL TEST] fetchBefore(to: $to) 호출');

      try {
        final beforeList = await remote.fetchBefore(to: to);
        debugPrint(
          '[BP REAL TEST] fetchBefore() count = ${beforeList.length}',
        );
      } catch (e, st) {
        debugPrint('[BP REAL TEST] fetchBefore() 예외: $e');
        debugPrint('$st');
      }
    }




    debugPrint('[BP REAL TEST] 완료');
  });
}

void printBpList(List<Bp> bpList){
  for (final bp in bpList) {
    debugPrint(
      '  - data_dt=${bp.dataDt}  '
          'BP=${bp.high}/${bp.low}  '
          'pulse=${bp.pulse}  '
          'memo="${bp.memo}"  '
          'measurement_type=${bp.measurementType}',
    );
  }
}