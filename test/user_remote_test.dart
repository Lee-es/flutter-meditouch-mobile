import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/core/extension/user_response_ext.dart';
import 'package:meditouch/data/model/response/user_response.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/user_remote_data_source_impl.dart';

void main(){
  test('API - UserRemteDataSourceImpl test',() async{


    final remote = ServiceLocator().userRemoteDataSource;

    late UserResponse response;
    try {
      response = await remote.getUser();
    } catch (e, st) {
      debugPrint('[User TEST] getUser() 예외: $e');
      debugPrint('$st');
      fail('getUser() 에서 예외 발생: $e');
    }
    debugPrint('[User API TEST] User Info');
    debugPrint(
      '  - userName=${response.userName}  '
          'phone=${response.formattedPhone}  '
          'gender=${response.genderText}  '
          'birthDate=${response.birthDate}  '
    );

  });
}