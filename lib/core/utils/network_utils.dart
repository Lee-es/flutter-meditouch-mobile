// lib/core/utils/network_utils.dart

import 'package:connectivity_plus/connectivity_plus.dart';

/// 네트워크 타입
enum NetworkType {
  none, // 네트워크 연결 없음
  wifi,
  mobile,
  ethernet,
  vpn,
  other,
}

class NetworkUtils {
  static final Connectivity _connectivity = Connectivity();

  static Future<NetworkType> getCurrentNetworkType() async {
    final List<ConnectivityResult> results = await _connectivity
        .checkConnectivity();

    return _mapResultsToType(results);
  }

  static Future<bool> hasNetworkConnection() async {
    final type = await getCurrentNetworkType();
    return type != NetworkType.none;
  }

  static NetworkType _mapResultsToType(List<ConnectivityResult> results) {
    if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
      return NetworkType.none;
    } else if (results.contains(ConnectivityResult.wifi)) {
      return NetworkType.wifi;
    } else if (results.contains(ConnectivityResult.ethernet)) {
      return NetworkType.ethernet;
    } else if (results.contains(ConnectivityResult.mobile)) {
      return NetworkType.mobile;
    } else if (results.contains(ConnectivityResult.vpn)) {
      return NetworkType.vpn;
    } else {
      return NetworkType.other;
    }
  }
}
