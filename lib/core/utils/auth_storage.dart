import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meditouch/config/config.dart';

class AuthStorage {
  final FlutterSecureStorage _storage;
  final SharedPreferences _prefs;
  AuthStorage(this._storage, this._prefs);

  static const String _keyAccessToken = 'auth_storage_access_token';
  static const String _keyRefreshToken = 'auth_storage_refresh_token';

  static const String _keyRefreshAtMs = 'auth_prefs_next_refresh_at_ms';
  static const String _keyRefreshRtMs = 'auth_prefs_next_refresh_rt_ms';

  static const String _keyLastLoginType = 'auth_prefs_last_login_type';

  Future<void> saveAccessTokens({
    required String accessToken,
    required int expiresAt,
  }) async {
    await _storage.write(key: _keyAccessToken, value: accessToken);
    final int ms = expiresAt * 1000;
    await _prefs.setInt(_keyRefreshAtMs, ms);
  }

  Future<void> saveRefreshTokens({
    required String refreshToken,
    required int expiresRt,
  }) async {
    await _storage.write(key: _keyRefreshToken, value: refreshToken);
    final int ms = expiresRt * 1000;
    await _prefs.setInt(_keyRefreshRtMs, ms);
  }

  Future<String?> getAccessToken() async {
    final accessToken = await _storage.read(key: _keyAccessToken);
    return accessToken;
  }

  Future<String?> getRefreshToken() async {
    final refreshToken = await _storage.read(key: _keyRefreshToken);
    return refreshToken;
  }

  Future<DateTime?> getNextAccessTokenRefreshAt() async {
    final ms = _prefs.getInt(_keyRefreshAtMs);
    if (ms == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  }

  Future<DateTime?> getNextRefreshTokenRefreshAt() async {
    final ms = _prefs.getInt(_keyRefreshRtMs);
    if (ms == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
    await _prefs.remove(_keyRefreshAtMs);
    await _prefs.remove(_keyRefreshRtMs);
  }

  Future<void> setLastLoginType(final SOCIAL social) async {
    await _prefs.setInt(_keyLastLoginType, social.code);
  }

  Future<SOCIAL?> getLastLoginType() async {
    final code = _prefs.getInt(_keyLastLoginType);
    if (code == null) {
      return null;
    }

    final SOCIAL? social = SOCIAL.socialFromCode(code);
    return social;
  }
}
