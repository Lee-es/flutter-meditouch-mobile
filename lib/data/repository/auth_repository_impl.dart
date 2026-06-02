import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/utils/auth_storage.dart';
import 'package:meditouch/data/model/access_token.dart';
import 'package:meditouch/data/model/request/at_refresh_request.dart';
import 'package:meditouch/data/model/request/join_request.dart';
import 'package:meditouch/data/model/request/login_oauth_request.dart';
import 'package:meditouch/data/model/request/sms_cert_number_request.dart';
import 'package:meditouch/data/model/response/at_refresh_response.dart';
import 'package:meditouch/data/model/response/signup_check_response.dart';
import 'package:meditouch/data/model/response/token_response.dart';
import 'package:meditouch/data/network/auth_remote_data_source_impl.dart';

abstract class AuthRepository {
  Future<SignupCheckResponse?> runLogin({
    required LoginOauthRequest data,
  });
  Future<void> logout();
  Future<bool> join({required JoinRequest data});
  Future<void> withdraw();
  Future<bool> sendCertNumber({
    required SmsCertNumberRequest data,
  });
  Future<AtRefreshResponse?> refreshAt({
    required AtRefreshRequest data,
  });
  Future<void> saveToken({required TokenResponse data});
  Future<void> saveAt({required AccessToken data});
  Future<String?> getRt();
  Future<String?> getAt();
  Future<DateTime?> getAtExp();
  Future<DateTime?> getRtExp();
  Future<void> setLastLoginType({required SOCIAL data});
  Future<SOCIAL?> getLastLoginType();
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthStorage _local;
  final AuthRemoteDataSource _remote;

  AuthRepositoryImpl({
    required AuthStorage local,
    required AuthRemoteDataSource remote,
  }): _local = local,
        _remote = remote;

  @override
  Future<bool> join({required JoinRequest data}) async{
    final response = await _remote.join(data: data);
    final checkData = response.data;
    if(checkData!=null){
      await saveToken(data:checkData);
      return true;
    }else{
      return false;
    }
  }

  @override
  Future<SignupCheckResponse?> runLogin({required LoginOauthRequest data}) async{
    final response = await _remote.login(data: data);
    final checkData = response.data;
    return checkData;
  }

  @override
  Future<void> logout() async{
    await _remote.logout();
   await _local.clear();
  }

  @override
  Future<AtRefreshResponse?> refreshAt({required AtRefreshRequest data}) async{
    final response = await _remote.refreshAt(data: data);
    final checkData = response.data;
    return checkData;
  }

  @override
  Future<bool> sendCertNumber({required SmsCertNumberRequest data}) async{
    final response = await _remote.sendCertNumber(data: data);
    final status =response.status;
    if(status!=200){
      return false;
    }else{
      return true;
    }
  }

  @override
  Future<void> withdraw() async{
    await _remote.withdraw();
    await _local.clear();
  }

  @override
  Future<String?> getAt() {
   final atToken = _local.getAccessToken();
   return atToken;
  }

  @override
  Future<String?> getRt() {
   final rtToken = _local.getRefreshToken();
   return rtToken;
  }

  @override
  Future<void> saveAt({required AccessToken data}) async {
    await _local.saveAccessTokens(accessToken: data.token, expiresAt: data.exp);
  }

  @override
  Future<void> saveToken({required TokenResponse data}) async {
    await _local.saveAccessTokens(accessToken: data.accessToken.token, expiresAt: data.accessToken.exp);
    await _local.saveRefreshTokens(refreshToken: data.refreshToken.token, expiresRt: data.refreshToken.exp);
  }

  @override
  Future<DateTime?> getAtExp() {
    final exp = _local.getNextAccessTokenRefreshAt();
    return exp;
  }

  @override
  Future<DateTime?> getRtExp() {
    final exp = _local.getNextRefreshTokenRefreshAt();
    return exp;
  }

  @override
  Future<void> setLastLoginType({required SOCIAL data}) async {
    await _local.setLastLoginType(data);
  }

  @override
  Future<SOCIAL?> getLastLoginType() async {
   final social = _local.getLastLoginType();
   return social;
  }

}