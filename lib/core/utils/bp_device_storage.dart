import 'package:shared_preferences/shared_preferences.dart';

class BpDeviceStorage {
  final SharedPreferences _prefs;

  BpDeviceStorage(this._prefs);

  static const String _keyRemoteId = 'bp_device_prefs_remote_id';
  static const String _keyPlatformName = 'bp_device_prefs_platform_name';

  Future<void> saveDeviceInfo({
    required String remoteId,
    required String platformName,
  }) async {
    await _prefs.setString(_keyRemoteId, remoteId);
    await _prefs.setString(_keyPlatformName, platformName);
  }

  Future<String?> getRemoteId() async {
    final remoteId = _prefs.getString(_keyRemoteId);
    return remoteId;
  }

  Future<String?> getPlatformName() async {
    final platformName = _prefs.getString(_keyPlatformName);
    return platformName;
  }

  Future<void> clear() async {
    await _prefs.remove(_keyRemoteId);
    await _prefs.remove(_keyPlatformName);
  }
}
