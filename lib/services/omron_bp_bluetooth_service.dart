/// omron_blood_pressure_service.dart
///
/// Omron 혈압계 전용 BLE 통신 서비스
///
/// 이 서비스는 Omron 혈압계(HEM-7142T2 등)와의 BLE 통신을 담당합니다.
/// 블루투스 공통 모듈(BluetoothService)을 활용하여 Omron 기기 전용 기능을 제공합니다.
///
/// 주요 기능:
/// - Omron 기기 자동 탐색 및 연결
/// - 혈압 측정 데이터 수신
/// - 기기 시간 동기화
/// - 자동 동기화 (주기적 연결 및 데이터 수집)
/// - 중복 데이터 필터링

import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart' as flutter_blue_plus;
import 'package:meditouch/core/utils/bp_device_storage.dart';

import 'package:meditouch/config/bluetooth_constants.dart';
import 'package:meditouch/config/service_locator.dart';
import 'package:meditouch/core/services/bluetooth_service.dart';
import 'package:meditouch/core/utils/omron_protocol_bp_parser.dart';
import 'package:meditouch/data/model/bp.dart';

/// Omron 혈압계 서비스 클래스
///
/// BleService를 활용하여 Omron 혈압계 전용 기능을 제공합니다.
class OmronBpBluetoothService {
  // ========================================
  // Private Fields
  // ========================================

  late final BleService _bluetoothService;

  late final BpDeviceStorage _deviceStorage;

  final StreamController<Bp> _bpDataController =
      StreamController<Bp>.broadcast();

  StreamSubscription<List<int>>? _bpDataSubscription;
  // Timer? _autoSyncTimer;

  // bool _isAutoSyncing = false;
  DateTime? _lastDataTime;
  Bp? _lastData;

  // ========================================
  // Getters
  // ========================================

  /// 혈압 데이터 스트림
  ///
  /// 측정된 혈압 데이터를 실시간으로 수신할 수 있는 스트림입니다.
  Stream<Bp> get bloodPressureDataStream => _bpDataController.stream;

  /// 연결 상태 스트림
  Stream<BleConnectionStatus> get connectionStatusStream =>
      _bluetoothService.connectionStatusStream;

  /// 현재 연결된 기기
  flutter_blue_plus.BluetoothDevice? get connectedDevice =>
      _bluetoothService.connectedDevice;

  /// 연결 여부
  bool get isConnected => _bluetoothService.isConnected;

  StreamSubscription<BleConnectionStatus>? _connSub;

  OmronBpBluetoothService() {
    _bluetoothService = BleService();
    _deviceStorage = ServiceLocator().bpDeviceStorage;
    _connSub?.cancel();
    _connSub = connectionStatusStream.listen((status) async {
      if (status == BleConnectionStatus.connected) {
        debugPrint('========connected 수신확인===========');
        await _setupBloodPressureService();
      } else if (status == BleConnectionStatus.disconnected) {
        debugPrint('========disconnected 수신확인===========');
        await _bpDataSubscription?.cancel();
        _bpDataSubscription = null;
      }
    });
  }

  // ========================================
  // Public Methods - Device Management
  // ========================================

  /// Omron 페어링된 기기 목록 조회
  ///
  /// Returns: Omron 키워드를 포함한 페어링된 기기 목록
  Future<List<flutter_blue_plus.BluetoothDevice>>
  getOmronBondedDevices() async {
    return await _bluetoothService.getBondedDevicesByKeywords(
      BluetoothConstants.omronDeviceKeywords,
    );
  }

  /// Omron 기기 스캔
  ///
  /// Omron 혈압계를 스캔하여 목록을 반환합니다.
  /// - 이름에 Omron 키워드가 포함된 기기
  /// - Blood Pressure Service UUID를 광고하는 기기
  ///
  /// Omron 공식 SDK 로직 기반:
  /// 1. 필터 없이 모든 기기 스캔
  /// 2. 광고 데이터에서 서비스 UUID 또는 기기 이름으로 필터링
  ///
  /// Returns: 발견된 Omron 기기 목록
  Future<List<flutter_blue_plus.BluetoothDevice>> scanForOmronDevices() async {
    final foundDevices = <String, flutter_blue_plus.BluetoothDevice>{};
    final processedDevices = <String>{};

    debugPrint(
      'Starting Omron device scan (no service filter, using advertisement data)...',
    );

    // ScanResult 구독으로 광고 데이터 접근
    StreamSubscription<List<flutter_blue_plus.ScanResult>>? subscription;

    try {
      // 스캔 시작 (필터 없음)
      await flutter_blue_plus.FlutterBluePlus.startScan(
        timeout: const Duration(seconds: BluetoothConstants.scanTimeoutSeconds),
      );

      // 광고 데이터를 포함한 스캔 결과 수신
      subscription = flutter_blue_plus.FlutterBluePlus.scanResults.listen((
        results,
      ) {
        for (var result in results) {
          final device = result.device;
          final deviceName = device.platformName.toUpperCase();
          final deviceId = device.remoteId.str;

          // 이미 처리된 기기는 스킵
          if (processedDevices.contains(deviceId)) {
            continue;
          }
          processedDevices.add(deviceId);

          bool isOmronDevice = false;
          String foundBy = '';

          // 방법 1: 기기 이름으로 Omron 기기 확인
          for (var keyword in BluetoothConstants.omronDeviceKeywords) {
            if (deviceName.contains(keyword.toUpperCase())) {
              isOmronDevice = true;
              foundBy = 'name ($deviceName)';
              break;
            }
          }

          // 방법 2: 광고 데이터의 서비스 UUID 확인 (핵심!)
          if (!isOmronDevice &&
              result.advertisementData.serviceUuids.isNotEmpty) {
            for (var uuid in result.advertisementData.serviceUuids) {
              // Blood Pressure Service UUID (0x1810) 확인
              if (uuid.toString().toUpperCase().contains('1810')) {
                isOmronDevice = true;
                foundBy = 'advertisement serviceUuid (${uuid.toString()})';
                break;
              }
            }
          }

          // 방법 3: 기기의 servicesList 확인 (이미 연결된 기기)
          if (!isOmronDevice && device.servicesList.isNotEmpty) {
            for (var service in device.servicesList) {
              final uuid = service.uuid.toString().toUpperCase();
              if (uuid.contains(
                BluetoothConstants.bloodPressureServiceUuid.toUpperCase(),
              )) {
                isOmronDevice = true;
                foundBy = 'connected servicesList (${service.uuid})';
                break;
              }
            }
          }

          // Omron 기기로 확인되면 추가
          if (isOmronDevice) {
            foundDevices[deviceId] = device;
            debugPrint('✓ Found Omron device by $foundBy: $deviceName ($deviceId)');
          }
        }
      });

      // 타임아웃 대기
      await Future.delayed(
        const Duration(seconds: BluetoothConstants.scanTimeoutSeconds),
      );
    } finally {
      // 정리
      await subscription?.cancel();
      await flutter_blue_plus.FlutterBluePlus.stopScan();
    }

    debugPrint('Scan completed: Found ${foundDevices.length} Omron device(s)');
    return foundDevices.values.toList();
  }

  /// Omron 기기 스캔 및 자동 연결 (하위 호환성 유지)
  ///
  /// Blood Pressure Service UUID(0x1810)를 가진 기기를 스캔하여
  /// 첫 번째로 발견된 기기에 자동으로 연결합니다.
  @Deprecated('Use scanForOmronDevices() instead for better device selection')
  Future<void> scanAndConnectToOmronDevice() async {
    final devices = await scanForOmronDevices();

    if (devices.isNotEmpty) {
      final flutter_blue_plus.BluetoothDevice device = devices.first;

      await connectToDevice(device, autoConnect: false);
    }
  }

  /// 특정 기기에 연결 및 데이터 구독 시작
  ///
  /// [device]: 연결할 Omron 기기
  /// [requestDataForSeconds]: 연결 후 데이터를 요청할 시간(초). null이면 무제한 대기
  Future<void> connectToDevice(
    flutter_blue_plus.BluetoothDevice device, {
    required bool autoConnect,
  }) async {
    try {
      await _bluetoothService.waitForAdapterOn();
      // 기기 연결
      await _bluetoothService.connect(device, autoConnect: autoConnect);

      // 서비스 탐색 및 설정
      // await _setupBloodPressureService();

      // 지정된 시간 동안 데이터 요청 대기
      // if (requestDataForSeconds != null) {
      //   // print('Waiting for data for $requestDataForSeconds seconds...');
      //   // await Future.delayed(Duration(seconds: requestDataForSeconds));
      //
      //   // 시간이 지나면 자동 연결 해제
      //   if (_bluetoothService.isConnected) {
      //     print('Data request timeout. Disconnecting...');
      //     // await disconnect();
      //   }
      // }
    } catch (e) {
      debugPrint('Error connecting to Omron device: $e');
      rethrow;
    }
  }

  ///  본딩 디바이스를 찾지 않고 저장된 Mac 주소로 디바이스 객체 생성후 연결 시도
  Future<void> tryConnectSavedDevice() async {
    // 1) prefs 등에서 저장된 remoteId 읽기
    final String? remoteId = await _deviceStorage.getRemoteId();

    if (remoteId == null) {
      debugPrint('[BLE] 저장된 remoteId 없음 → 자동 연결 스킵');
      return;
    }
    final device = _setBluetoothDevice(remoteId);
    try {
      debugPrint('[BLE] 저장된 Omron 디바이스에 자동 연결 시도: $remoteId');
      await connectToDevice(device, autoConnect: true);
    } catch (e) {
      debugPrint('[BLE] 자동 연결 실패: $e');
      rethrow;
    }
  }

  /// 차후 필요시 Bonded 상태 확인이 필요시 해당 함수 사용
  Future<bool> checkIsBonded() async {
    // 1) prefs 등에서 저장된 remoteId 읽기
    final String? remoteId = await _deviceStorage.getRemoteId();

    if (remoteId == null) {
      debugPrint('[BLE] 저장된 remoteId 없음');
      return false;
    }

    // 2) Omron 본딩 디바이스 리스트 조회
    final devices = await getOmronBondedDevices();

    if (devices.isEmpty) {
      debugPrint('[BLE] 본딩된 Omron 디바이스 없음');
      return false;
    }

    // 3) remoteId 가 일치하는 디바이스 찾기
    flutter_blue_plus.BluetoothDevice? target;

    for (final d in devices) {
      final checkRemoteId = d.remoteId.str;
      if (checkRemoteId == remoteId) {
        target = d;
        break;
      }
    }

    // 4) 매칭된 디바이스 없으면 종료
    if (target == null) {
      debugPrint('[BLE] 저장된 remoteId($remoteId) 와 일치하는 본딩 디바이스 없음');
      return false;
    } else {
      debugPrint('[BLE] 저장된 remoteId($remoteId) 와 일치하는 본딩 디바이스');
      return true;
    }
  }

  /// 기기 연결 해제
  Future<void> disconnect() async {
    await _bpDataSubscription?.cancel();
    _bpDataSubscription = null;
    await _bluetoothService.disconnect();
  }

  // ========================================
  // Public Methods - Auto Sync
  // ========================================

  // /// 자동 동기화 시작
  // ///
  // /// 주기적으로 페어링된 Omron 기기에 연결하여 데이터를 수집합니다.
  // /// 5초마다 실행되며, 이미 연결된 경우는 건너뜁니다.
  // ///
  // /// 각 기기에 대해 5초간 데이터를 요청하고 자동으로 연결을 해제합니다.
  // void startAutoSync() {
  //   stopAutoSync();
  //   print(
  //       'Starting auto sync: Connecting to bonded devices every ${BluetoothConstants.autoSyncIntervalSeconds} seconds');
  //
  //   _autoSyncTimer = Timer.periodic(
  //     const Duration(seconds: BluetoothConstants.autoSyncIntervalSeconds),
  //     (timer) async {
  //       // 이미 동기화 중이거나 연결된 경우 스킵
  //       if (_isAutoSyncing || _bluetoothService.isConnected) {
  //         return;
  //       }
  //
  //       try {
  //         _isAutoSyncing = true;
  //         final devices = await getOmronBondedDevices();
  //
  //         if (devices.isEmpty) {
  //           print('Auto sync: No bonded devices found');
  //           return;
  //         }
  //
  //         print('Auto sync: Found ${devices.length} bonded device(s)');
  //
  //         for (var device in devices) {
  //           // 현재 기기가 이미 연결된 경우 스킵
  //           if (_bluetoothService.connectedDevice?.remoteId.str ==
  //                   device.remoteId.str &&
  //               _bluetoothService.isConnected) {
  //             continue;
  //           }
  //
  //           try {
  //             print(
  //                 'Auto sync: Attempting to connect to ${device.platformName} (${device.remoteId.str})');
  //
  //             // 5초간 데이터 요청
  //             await connectToDevice(device, requestDataForSeconds: 5);
  //
  //             print('Auto sync: Completed for ${device.platformName}');
  //
  //             // 다음 기기로 넘어가기 전 짧은 대기
  //             await Future.delayed(const Duration(milliseconds: 500));
  //           } catch (e) {
  //             print(
  //                 'Auto sync: Failed to connect to ${device.remoteId.str}: $e');
  //           }
  //         }
  //       } catch (e) {
  //         print('Auto sync error: $e');
  //       } finally {
  //         _isAutoSyncing = false;
  //       }
  //     },
  //   );
  // }

  // /// 자동 동기화 중지
  // void stopAutoSync() {
  //   _autoSyncTimer?.cancel();
  //   _autoSyncTimer = null;
  //   print('Stopped auto sync');
  // }

  // ========================================
  // Private Methods - Service Setup
  // ========================================

  /// 혈압 서비스 설정
  ///
  /// Blood Pressure Service와 Current Time Service를 찾아 설정합니다.
  Future<void> _setupBloodPressureService() async {
    try {
      final services = await _bluetoothService.discoverServices();

      // Blood Pressure Service 찾기
      flutter_blue_plus.BluetoothService? bpService;
      // flutter_blue_plus.BluetoothService? timeService;

      for (var service in services) {
        final uuid = service.uuid.toString().toUpperCase();

        if (uuid.contains(BluetoothConstants.bloodPressureServiceUuid)) {
          bpService = service;
          break;
        }

        // if (uuid.contains(BluetoothConstants.currentTimeServiceUuid)) {
        //   timeService = service;
        // }
      }

      // 시간 동기화
      // if (timeService != null) {
      //   // await _syncCurrentTime(timeService);
      // }

      // 혈압 측정 데이터 구독
      if (bpService != null) {
        await _subscribeToBloodPressureMeasurement(bpService);
        debugPrint('Subscribed to BP measurement - waiting for data...');
      } else {
        debugPrint('Warning: Blood Pressure Service not found');
      }
    } catch (e) {
      debugPrint('Error setting up Blood Pressure Service: $e');
      rethrow;
    }
  }

  /// Current Time 동기화
  ///
  /// 기기의 시간을 현재 시스템 시간으로 설정합니다.
  ///
  /// [service]: Current Time Service
  // ignore: unused_element
  Future<void> _syncCurrentTime(
    flutter_blue_plus.BluetoothService service,
  ) async {
    try {
      // Current Time Characteristic 찾기
      final characteristic = _bluetoothService.findCharacteristic(
        service,
        BluetoothConstants.currentTimeCharUuid,
      );

      if (characteristic == null) {
        debugPrint('Current Time Characteristic not found');
        return;
      }

      // 현재 시간 데이터 생성
      final now = DateTime.now();
      final timeData = _buildCurrentTimeData(now);

      // 시간 쓰기
      await _bluetoothService.writeCharacteristic(characteristic, timeData);
      debugPrint('Time synced successfully: $now');
    } catch (e) {
      debugPrint('Failed to sync time: $e');
    }
  }

  /// Current Time 데이터 생성
  ///
  /// Bluetooth Current Time Service Format에 맞는 데이터를 생성합니다.
  /// Format: Year(2) + Month(1) + Day(1) + Hour(1) + Min(1) + Sec(1) +
  ///         DayOfWeek(1) + Fractions(1) + AdjustReason(1) = 10 bytes
  ///
  /// [dateTime]: 변환할 날짜/시간
  /// Returns: Current Time 포맷의 바이트 배열
  List<int> _buildCurrentTimeData(DateTime dateTime) {
    final writer = ByteData(BluetoothConstants.currentTimeDataSize);

    writer.setUint16(0, dateTime.year, Endian.little); // Year (2 bytes)
    writer.setUint8(2, dateTime.month); // Month (1 byte)
    writer.setUint8(3, dateTime.day); // Day (1 byte)
    writer.setUint8(4, dateTime.hour); // Hour (1 byte)
    writer.setUint8(5, dateTime.minute); // Minute (1 byte)
    writer.setUint8(6, dateTime.second); // Second (1 byte)

    // Day of Week (1 byte): 0=Unknown, 1=Monday, ..., 7=Sunday
    final dayOfWeek = dateTime.weekday == 7 ? 0 : dateTime.weekday;
    writer.setUint8(7, dayOfWeek);

    writer.setUint8(8, 0); // Fractions256 (1 byte)
    writer.setUint8(9, 0); // Adjust Reason (1 byte)

    return writer.buffer.asUint8List();
  }

  /// Blood Pressure Measurement 구독
  ///
  /// [service]: Blood Pressure Service
  Future<void> _subscribeToBloodPressureMeasurement(
    flutter_blue_plus.BluetoothService service,
  ) async {
    try {
      // BP Measurement Characteristic 찾기
      final characteristic = _bluetoothService.findCharacteristic(
        service,
        BluetoothConstants.bloodPressureMeasurementCharUuid,
      );

      if (characteristic == null) {
        debugPrint('Blood Pressure Measurement Characteristic not found');
        return;
      }

      // 구독 취소 (중복 방지)
      await _bpDataSubscription?.cancel();
      _bpDataSubscription = null;

      // 새로운 구독 시작
      _bpDataSubscription = await _bluetoothService.subscribeToCharacteristic(
        characteristic,
        _handleBloodPressureData,
      );

      debugPrint('Subscribed to Blood Pressure Measurement');
    } catch (e) {
      debugPrint('Error subscribing to BP measurement: $e');
      rethrow;
    }
  }

  // ========================================
  // Private Methods - Data Handling
  // ========================================

  /// 혈압 데이터 처리
  ///
  /// BLE로 수신된 혈압 측정 데이터를 파싱하고 스트림에 전달합니다.
  ///
  /// [data]: Blood Pressure Measurement 데이터
  void _handleBloodPressureData(List<int> data) {
    try {
      // 데이터 파싱
      final bpData = OmronProtocolBpParser.parse(data);

      // 중복 데이터 확인
      if (_isDuplicateData(bpData)) {
        debugPrint('Duplicate data ignored: $bpData');
        return;
      }

      // 데이터 저장 및 전송
      _lastDataTime = DateTime.now();
      _lastData = bpData;
      _bpDataController.add(bpData);

      debugPrint('New Measurement: $bpData');

      // 데이터 수신 후 연결 해제
      // _scheduleDisconnection();
    } catch (e) {
      debugPrint('Error handling blood pressure data: $e');
    }
  }

  /// 중복 데이터 확인
  ///
  /// 같은 데이터가 짧은 시간 내에 여러 번 수신되는 것을 방지합니다.
  ///
  /// [newData]: 확인할 새 데이터
  /// Returns: 중복 여부
  bool _isDuplicateData(Bp newData) {
    if (_lastDataTime == null || _lastData == null) {
      return false;
    }

    final now = DateTime.now();
    final timeDiff = now.difference(_lastDataTime!);

    // 시간 간격 확인
    if (timeDiff.inSeconds >=
        BluetoothConstants.duplicateDataThresholdSeconds) {
      return false;
    }

    // 데이터 값 비교
    return _lastData!.high == newData.high &&
        _lastData!.low == newData.low &&
        _lastData!.pulse == newData.pulse;
  }

  /// 데이터 수신 후 자동 연결 해제 예약
  // ignore: unused_element
  void _scheduleDisconnection() {
    Future.delayed(
      const Duration(seconds: BluetoothConstants.dataReceiveDelaySeconds),
      () async {
        if (_bluetoothService.isConnected) {
          await disconnect();
          debugPrint('Disconnected after receiving data');
        }
      },
    );
  }

  /// 페어링시 remteID(MAC)를 저장  스캔을 하지 않고 디바이스 객체를 바로 만들어서 연결 시도
  flutter_blue_plus.BluetoothDevice _setBluetoothDevice(String remoteId) {
    final device = flutter_blue_plus.BluetoothDevice.fromId(remoteId);
    return device;
  }

  // ========================================
  // Dispose
  // ========================================

  Future<void> setDevice({
    required final String remoteId,
    required final String platformName,
  }) async {
    await _deviceStorage.saveDeviceInfo(
      remoteId: remoteId,
      platformName: platformName,
    );
  }

  /// 리소스 정리
  Future<void> dispose() async {
    _connSub?.cancel();
    _bpDataSubscription?.cancel();
    _bluetoothService.dispose();
    _bpDataController.close();

    debugPrint('OmronBloodPressureService disposed');
  }
}
