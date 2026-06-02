/// permission_helper.dart
///
/// 권한 요청 헬퍼 유틸리티
///
/// 이 파일은 애플리케이션에서 필요한 시스템 권한을 요청하는
/// 헬퍼 함수를 제공합니다.
///
/// 주요 권한:
/// - 블루투스 스캔 (Android 12+)
/// - 블루투스 연결 (Android 12+)
/// - 위치 (Android 11 이하)

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

/// 권한 헬퍼 클래스
class PermissionHelper {
  // Private constructor to prevent instantiation
  PermissionHelper._();

  // ========================================
  // Public Methods
  // ========================================

  /// 블루투스 사용에 필요한 모든 권한 요청
  ///
  /// Android 12+ (API 31+):
  /// - BLUETOOTH_SCAN
  /// - BLUETOOTH_CONNECT
  ///
  /// Android 11 이하:
  /// - ACCESS_FINE_LOCATION (BLE 스캔에 필요)
  ///
  /// Returns: 모든 권한이 허용되었는지 여부
  ///
  /// 예제:
  /// ```dart
  /// bool granted = await PermissionHelper.requestBluetoothPermissions();
  /// if (granted) {
  ///   debugPrint('모든 권한이 허용되었습니다');
  /// } else {
  ///   debugPrint('일부 권한이 거부되었습니다');
  /// }
  /// ```
  static Future<bool> requestBluetoothPermissions() async {
    try {
      // Android 12+ (API 31+) 권한
      final permissions = [
        Permission.bluetoothScan,
        Permission.bluetoothConnect,
        Permission.location,
      ];

      // 권한 요청
      final statuses = await permissions.request();

      // 결과 로깅
      statuses.forEach((permission, status) {
        debugPrint('Permission ${permission.toString()}: $status');
      });

      // 모든 권한 확인
      bool allGranted = true;
      for (var permission in permissions) {
        final status = await permission.status;
        if (!status.isGranted) {
          allGranted = false;
          debugPrint('Permission denied: $permission');
        }
      }

      return allGranted;
    } catch (e) {
      debugPrint('Error requesting permissions: $e');
      return false;
    }
  }

  /// 블루투스 스캔 권한 확인
  ///
  /// Returns: 권한이 허용되었는지 여부
  static Future<bool> hasBluetoothScanPermission() async {
    try {
      final status = await Permission.bluetoothScan.status;
      return status.isGranted;
    } catch (e) {
      debugPrint('Error checking bluetoothScan permission: $e');
      return false;
    }
  }

  /// 블루투스 연결 권한 확인
  ///
  /// Returns: 권한이 허용되었는지 여부
  static Future<bool> hasBluetoothConnectPermission() async {
    try {
      final status = await Permission.bluetoothConnect.status;
      return status.isGranted;
    } catch (e) {
      debugPrint('Error checking bluetoothConnect permission: $e');
      return false;
    }
  }

  /// 위치 권한 확인
  ///
  /// Returns: 권한이 허용되었는지 여부
  static Future<bool> hasLocationPermission() async {
    try {
      final status = await Permission.location.status;
      return status.isGranted;
    } catch (e) {
      debugPrint('Error checking location permission: $e');
      return false;
    }
  }

  /// 권한 설정 화면 열기
  ///
  /// 사용자가 권한을 거부한 경우, 앱 설정 화면으로 이동하여
  /// 수동으로 권한을 허용할 수 있도록 합니다.
  ///
  /// Returns: 설정 화면이 열렸는지 여부
  static Future<bool> openAppSettings() async {
    try {
      return await openAppSettings();
    } catch (e) {
      debugPrint('Error opening app settings: $e');
      return false;
    }
  }
}
