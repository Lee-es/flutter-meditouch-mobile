import 'package:flutter/material.dart';
import 'package:meditouch/core/utils/user_storage.dart';
import 'package:meditouch/data/model/request/join_site_request.dart';
import 'package:meditouch/data/model/response/user_response.dart';
import 'package:meditouch/data/model/response/user_site_response.dart';
import 'package:meditouch/data/network/user_remote_data_source_impl.dart';

abstract class UserRepository {
  Future<UserResponse> getUser();
  Future<UserSiteResponse> getSite();
  Future<String> joinSite({required JoinSiteRequest data});
  Future<String> withdrawSite();
  Future<void> logout();
  Future<void> withdraw();
  Future<bool> isSite();
}

class UserRepositoryImpl implements UserRepository {
  final UserStorage _local;
  final UserRemoteDataSource _remote;

  UserRepositoryImpl({
    required UserStorage local,
    required UserRemoteDataSource remote,
  }) : _local = local,
       _remote = remote;

  @override
  Future<UserResponse> getUser() async {
    final user = await _local.getUser();
    if (user != null) {
      return user;
    } else {
      final remoteUser = await _remote.getUser();
      _local.setUser(remoteUser);
      return remoteUser;
    }
  }

  @override
  Future<UserSiteResponse> getSite() async {
    final site = await _local.getSite();
    if (site != null) {
      return site;
    } else {
      final remoteSite = await _remote.getSite();
      _local.setSite(remoteSite);
      return remoteSite;
    }
  }

  @override
  Future<String> joinSite({required JoinSiteRequest data}) async {
    final response = await _remote.joinSite(data: data);
    final checkData = response.data;
    debugPrint('[UserRepository] $checkData');
    if (checkData != null) {
      if (checkData.isJoined) {
        final siteName = checkData.siteName;
        final siteLogoUrl = checkData.siteLogoUrl;

        final siteInfo = UserSiteResponse(
          siteName: siteName ?? ' ',
          siteLogoUrl: siteLogoUrl ?? ' ',
        );
        await _local.setSite(siteInfo);
        return '';
      }
    }
    return response.message;
  }

  @override
  Future<String> withdrawSite() async {
    final response = await _remote.withdrawSite();
    final status = response.status;
    String msg;
    if (status == 200) {
      await _local.clearSiteData();
      msg = '';
    } else {
      msg = '다시 시도 해주세요.';
    }
    return msg;
  }

  @override
  Future<void> logout() async{
    await _local.clearUserData();
    await _local.clearSiteData();
  }

  @override
  Future<void> withdraw() async{
    await _local.clearUserData();
    await _local.clearSiteData();
  }

  @override
  Future<bool> isSite() async {
    final bool = await _local.checkIsSite();
    if(bool){
      await getSite();
    }
    return bool;
  }
}
