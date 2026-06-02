import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:meditouch/data/model/response/user_response.dart';
import 'package:meditouch/data/model/response/user_site_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserStorage {
  final FlutterSecureStorage _storage;
  final SharedPreferences _prefs;
  UserStorage(this._storage, this._prefs);

  static const String _keyUserName = 'user_storage_user_name';
  static const String _keyPhone = 'user_storage_phone';
  static const String _keyGender = 'user_storage_gender';
  static const String _keyBirthDate = 'user_storage_birth_date';
  static const String _keyIsSite = 'user_storage_is_site';
  static const String _keyCheckIsSite = 'user_prefs_is_site';
  static const String _keySiteName = 'user_prefs_site_name';
  static const String _keySiteLogoUrl = 'user_prefs_logo_url';

  Future<void> setUser(UserResponse data) async {
    await _storage.write(key: _keyUserName, value: data.userName);
    await _storage.write(key: _keyPhone, value: data.phone);
    await _storage.write(key: _keyGender, value: data.gender.toString());
    await _storage.write(key: _keyBirthDate, value: data.birthDate);
    await _storage.write(key: _keyIsSite, value: data.isSite.toString());
    await _prefs.setBool(_keyCheckIsSite, data.isSite);
  }

  Future<UserResponse?> getUser() async {
    final userName = await _storage.read(key: _keyUserName);
    final phone = await _storage.read(key: _keyPhone);
    final gender = await _storage.read(key: _keyGender);
    final birthDate = await _storage.read(key: _keyBirthDate);
    final isSite = await _storage.read(key: _keyIsSite);

    if (userName == null) return null;

    return UserResponse(
      userName: userName,
      phone: phone!,
      gender: gender == 'true',
      birthDate: birthDate!,
      isSite: isSite == 'true',
    );
  }

  Future<void> setSite(UserSiteResponse data) async {
    await _prefs.setString(_keySiteName, data.siteName);
    await _prefs.setString(_keySiteLogoUrl, data.siteLogoUrl);
    await _prefs.setBool(_keyCheckIsSite, true);
    await _storage.write(key: UserStorage._keyIsSite, value: 'true');
  }

  Future<UserSiteResponse?> getSite() async {
    final siteName = _prefs.getString(_keySiteName);
    final siteLogoUrl = _prefs.getString(_keySiteLogoUrl);

    if (siteName == null) return null;

    return UserSiteResponse(siteName: siteName, siteLogoUrl: siteLogoUrl!);
  }

  Future<bool> checkIsSite() async {
    final bool? isSite = _prefs.getBool(_keyCheckIsSite);
    return isSite ?? false;
  }

  Future<void> clearUserData() async {
    await _storage.deleteAll();
  }

  Future<void> clearSiteData() async {
    await _prefs.remove(_keyCheckIsSite);
    await _prefs.remove(_keySiteName);
    await _prefs.remove(_keySiteLogoUrl);
    await _storage.write(key: UserStorage._keyIsSite, value: 'false');
  }
}
