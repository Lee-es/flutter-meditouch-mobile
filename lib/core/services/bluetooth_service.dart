import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import 'package:meditouch/config/bluetooth_constants.dart';

/// BLE 연결 상태를 나타내는 열거형
enum BleConnectionStatus { disconnected, connecting, connected, disconnecting }

/// 블루투스 공통 서비스 클래스
///
/// 재사용 가능한 BLE 통신 기능을 제공하는 서비스입니다.
/// 특정 기기에 종속되지 않는 범용 기능을 포함합니다.
class BleService {
  // ========================================
  // Private Fields
  // ========================================

  BluetoothDevice? _connectedDevice;
  StreamSubscription<List<ScanResult>>? _scanSubscription;
  StreamSubscription<BluetoothConnectionState>? _connectionStateSubscription;

  final StreamController<BleConnectionStatus> _connectionStatusController =
      StreamController<BleConnectionStatus>.broadcast();

  BleConnectionStatus _currentStatus = BleConnectionStatus.disconnected;

  // ========================================
  // Getters
  // ========================================

  /// 현재 연결된 기기
  BluetoothDevice? get connectedDevice => _connectedDevice;

  /// 현재 연결 상태 스트림
  Stream<BleConnectionStatus> get connectionStatusStream =>
      _connectionStatusController.stream;

  /// 현재 연결 상태
  BleConnectionStatus get currentStatus => _currentStatus;

  /// 기기가 연결되어 있는지 여부
  bool get isConnected => _connectedDevice?.isConnected ?? false;

  // ========================================
  // Public Methods - Device Discovery
  // ========================================

  // 🔹 어댑터 상태 관련 필드 추가
  BluetoothAdapterState? _lastAdapterState;
  StreamSubscription<BluetoothAdapterState>? _adapterStateSubscription;

  BleService() {
    // 🔹 플러그인 / 어댑터 상태를 항상 듣고 있게 설정
    _adapterStateSubscription = FlutterBluePlus.adapterState.listen((state) {
      _lastAdapterState = state;
      debugPrint('[BLE] Adapter already ON');
      ('[BLE] adapterState changed: $state');
    });
  }

  // 🔹 외부에서 “어댑터가 ON 될 때까지 기다리는” 헬퍼
  Future<void> waitForAdapterOn() async {
    // 1) 최근 상태를 한 번 확인
    final current =
        _lastAdapterState ?? await FlutterBluePlus.adapterState.first;
    if (current == BluetoothAdapterState.on) {
      debugPrint('[BLE] Adapter already ON');
      return;
    }

    // 2) 아직 ON이 아니면, on 될 때까지 블록
    debugPrint('[BLE] Waiting for adapter to turn ON...');
    await FlutterBluePlus.adapterState.firstWhere(
      (s) => s == BluetoothAdapterState.on,
    );
    debugPrint('[BLE] Adapter is ON now');
  }

  /// 페어링된 모든 기기 조회
  ///
  /// Returns: 시스템에 페어링된 BLE 기기 목록
  Future<List<BluetoothDevice>> getBondedDevices() async {
    try {
      return await FlutterBluePlus.bondedDevices;
    } catch (e) {
      debugPrint('Error getting bonded devices: $e');
      return [];
    }
  }

  /// 특정 키워드로 페어링된 기기 필터링
  ///
  /// [keywords]: 검색할 키워드 목록 (대소문자 무시)
  /// Returns: 키워드와 일치하는 기기 목록
  Future<List<BluetoothDevice>> getBondedDevicesByKeywords(
    List<String> keywords,
  ) async {
    final bondedDevices = await getBondedDevices();
    final filteredDevices = <BluetoothDevice>[];

    for (var device in bondedDevices) {
      final name = device.platformName.toUpperCase();
      for (var keyword in keywords) {
        if (name.contains(keyword.toUpperCase())) {
          filteredDevices.add(device);
          break;
        }
      }
    }

    return filteredDevices;
  }

  /// BLE 기기 스캔 시작
  ///
  /// [serviceUuids]: 필터링할 서비스 UUID 목록 (비어있으면 모든 기기 스캔)
  /// [timeout]: 스캔 타임아웃 시간
  /// [onDeviceFound]: 기기 발견 시 호출되는 콜백
  Future<void> startScan({
    List<String> serviceUuids = const [],
    Duration timeout = const Duration(
      seconds: BluetoothConstants.scanTimeoutSeconds,
    ),
    Function(BluetoothDevice device)? onDeviceFound,
  }) async {
    try {
      // 기존 스캔 중지
      await stopScan();

      // 서비스 UUID 필터 생성
      final filters = serviceUuids.map((uuid) => Guid(uuid)).toList();

      // 스캔 시작
      await FlutterBluePlus.startScan(withServices: filters, timeout: timeout);

      // 스캔 결과 리스너 등록
      _scanSubscription = FlutterBluePlus.scanResults.listen((results) {
        for (var result in results) {
          // ScanResult를 통해 광고 데이터도 함께 전달
          onDeviceFound?.call(result.device);
        }
      });
    } catch (e) {
      debugPrint('Error starting scan: $e');
      rethrow;
    }
  }

  /// BLE 스캔 중지
  Future<void> stopScan() async {
    try {
      await _scanSubscription?.cancel();
      _scanSubscription = null;

      if (FlutterBluePlus.isScanningNow) {
        await FlutterBluePlus.stopScan();
      }
    } catch (e) {
      debugPrint('Error stopping scan: $e');
    }
  }

  // ========================================
  // Public Methods - Connection Management
  // ========================================

  /// 기기에 연결
  ///
  /// [device]: 연결할 BLE 기기
  /// [autoConnect]: 자동 재연결 여부
  /// [createBond]: 페어링 시도 여부
  Future<void> connect(
    BluetoothDevice device, {
    required bool autoConnect,
    bool createBond = true,
  }) async {
    try {
      // 먼저 connectionState listen 걸어두기 (현재 상태 포함)
      _connectionStateSubscription?.cancel();
      _connectionStateSubscription = device.connectionState.listen((state) {
        _handleConnectionStateChange(device, state);
      });

      if (device.isConnected) {
        _updateConnectionStatus(BleConnectionStatus.connected);
        return;
      }

      _updateConnectionStatus(BleConnectionStatus.connecting);

      await device.connect(
        autoConnect: autoConnect,
        mtu: null,
        license: License.free,
      );
      _connectedDevice = device;
    } catch (e) {
      _updateConnectionStatus(BleConnectionStatus.disconnected);
      debugPrint('Connection error: $e');
      rethrow;
    }
  }

  /// 기기 연결 해제
  Future<void> disconnect() async {
    if (_connectedDevice == null) return;

    try {
      _updateConnectionStatus(BleConnectionStatus.disconnecting);
      debugPrint('Disconnecting from ${_connectedDevice!.remoteId.str}...');

      await _connectedDevice!.disconnect();
      _connectedDevice = null;

      _updateConnectionStatus(BleConnectionStatus.disconnected);
      debugPrint('Device disconnected');
    } catch (e) {
      debugPrint('Disconnection error: $e');
      rethrow;
    }
  }

  // ========================================
  // Public Methods - Service & Characteristic
  // ========================================

  /// 연결된 기기의 서비스 탐색
  ///
  /// Returns: 탐색된 서비스 목록
  Future<List<BluetoothService>> discoverServices() async {
    if (_connectedDevice == null || !_connectedDevice!.isConnected) {
      throw Exception('No device connected');
    }

    try {
      debugPrint('Discovering services...');
      final services = await _connectedDevice!.discoverServices();
      debugPrint('Found ${services.length} services');
      return services;
    } catch (e) {
      debugPrint('Error discovering services: $e');
      rethrow;
    }
  }

  /// 특정 UUID의 서비스 찾기
  ///
  /// [serviceUuid]: 찾을 서비스 UUID
  /// [services]: 검색할 서비스 목록 (null이면 자동 탐색)
  /// Returns: 찾은 서비스 (없으면 null)
  Future<BluetoothService?> findService(
    String serviceUuid, {
    List<BluetoothService>? services,
  }) async {
    services ??= await discoverServices();

    for (var service in services) {
      if (service.uuid.toString().toUpperCase().contains(
        serviceUuid.toUpperCase(),
      )) {
        return service;
      }
    }

    return null;
  }

  /// 서비스에서 특정 UUID의 특성 찾기
  ///
  /// [service]: 검색할 서비스
  /// [characteristicUuid]: 찾을 특성 UUID
  /// Returns: 찾은 특성 (없으면 null)
  BluetoothCharacteristic? findCharacteristic(
    BluetoothService service,
    String characteristicUuid,
  ) {
    for (var characteristic in service.characteristics) {
      if (characteristic.uuid.toString().toUpperCase().contains(
        characteristicUuid.toUpperCase(),
      )) {
        return characteristic;
      }
    }

    return null;
  }

  /// 특성에 알림 구독
  ///
  /// [characteristic]: 구독할 특성
  /// [onData]: 데이터 수신 시 호출되는 콜백
  /// Returns: 구독 스트림
  Future<StreamSubscription<List<int>>> subscribeToCharacteristic(
    BluetoothCharacteristic characteristic,
    void Function(List<int> data) onData,
  ) async {
    try {
      // 알림 활성화
      await characteristic.setNotifyValue(true);
      debugPrint('Subscribed to characteristic: ${characteristic.uuid}');

      // 데이터 스트림 리스너 등록
      return characteristic.lastValueStream.listen((value) {
        if (value.isNotEmpty) {
          onData(value);
        }
      });
    } catch (e) {
      debugPrint('Error subscribing to characteristic: $e');
      rethrow;
    }
  }

  /// 특성에 데이터 쓰기
  ///
  /// [characteristic]: 쓸 특성
  /// [data]: 쓸 데이터
  Future<void> writeCharacteristic(
    BluetoothCharacteristic characteristic,
    List<int> data,
  ) async {
    try {
      await characteristic.write(data);
      debugPrint('Data written to characteristic: ${characteristic.uuid}');
    } catch (e) {
      debugPrint('Error writing to characteristic: $e');
      rethrow;
    }
  }

  // ========================================
  // Private Methods
  // ========================================

  /// 연결 상태 변경 처리
  void _handleConnectionStateChange(
    BluetoothDevice device,
    BluetoothConnectionState state,
  ) {
    debugPrint('Connection state changed: $state');

    switch (state) {
      case BluetoothConnectionState.connected:
        _updateConnectionStatus(BleConnectionStatus.connected);
        break;
      case BluetoothConnectionState.disconnected:
        if (_connectedDevice?.remoteId.str == device.remoteId.str) {
          _updateConnectionStatus(BleConnectionStatus.disconnected);
        }
        break;
      // ignore: deprecated_member_use
      case BluetoothConnectionState.connecting:
        _updateConnectionStatus(BleConnectionStatus.connecting);
        break;
      // ignore: deprecated_member_use
      case BluetoothConnectionState.disconnecting:
        _updateConnectionStatus(BleConnectionStatus.disconnecting);
        break;
    }
  }

  /// 연결 상태 업데이트
  void _updateConnectionStatus(BleConnectionStatus status) {
    _currentStatus = status;
    _connectionStatusController.add(status);
  }

  // ========================================
  // Dispose
  // ========================================

  /// 리소스 정리
  void dispose() {
    _scanSubscription?.cancel();
    _connectionStateSubscription?.cancel();
    _adapterStateSubscription?.cancel();
    _connectedDevice?.clearGattCache();
    _connectedDevice?.disconnect();
    _connectionStatusController.close();
    debugPrint('BleService disposed');
  }
}
