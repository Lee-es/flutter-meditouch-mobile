import 'package:meditouch/core/utils/sfloat_parser.dart';

import 'package:meditouch/config/bluetooth_constants.dart';

import 'package:meditouch/config/config.dart';
import 'package:meditouch/data/model/bp.dart';

///
/// BLE Blood Pressure Measurement 데이터 파서
///
/// 이 파일은 BLE Blood Pressure Service(0x1810)의 Blood Pressure Measurement
/// Characteristic(0x2A35)에서 수신한 데이터를 파싱하는 유틸리티를 제공합니다.
///
/// Blood Pressure Measurement Format:
/// - Flags (1 byte): 데이터 포맷 정보
/// - Systolic (2 bytes): 수축기 혈압 (SFLOAT)
/// - Diastolic (2 bytes): 이완기 혈압 (SFLOAT)
/// - Mean Arterial Pressure (2 bytes): 평균 동맥압 (SFLOAT)
/// - Timestamp (7 bytes, optional): 측정 시간
/// - Pulse Rate (2 bytes, optional): 맥박수 (SFLOAT)
/// - User ID (1 byte, optional): 사용자 ID
/// - Measurement Status (2 bytes, optional): 측정 상태

class OmronProtocolBpParser {
  // Private constructor to prevent instantiation
  OmronProtocolBpParser._();

  // ========================================
  // Constants
  // ========================================

  /// Timestamp 데이터 크기 (바이트)
  static const int _timestampSize = 7;

  /// SFLOAT 데이터 크기 (바이트)
  static const int _sfloatSize = 2;

  // ========================================
  // Public Methods
  // ========================================

  /// Blood Pressure Measurement 데이터 파싱
  ///
  /// [data]: BLE Blood Pressure Measurement 데이터
  /// Returns: 파싱된 Bp 객체
  ///
  /// Throws:
  /// - ArgumentError: 데이터가 최소 크기보다 작은 경우
  ///
  /// 예제:
  /// ```dart
  /// List<int> rawData = [0x00, 0x78, 0x00, 0x50, 0x00, 0x64, 0x00];
  /// Bp data = OmronProtocolBpParser.parse(rawData);
  /// print(data.systolic); // 120.0
  /// print(data.diastolic); // 80.0
  /// ```
  static Bp parse(List<int> data) {
    // 최소 데이터 크기 확인 (Flags + SYS + DIA + MAP = 7 bytes)
    if (data.length < 7) {
      throw ArgumentError(
        'Blood Pressure Measurement data too short: ${data.length} bytes',
      );
    }

    int offset = 0;

    // Flags 파싱
    final flags = _parseFlags(data[offset++]);

    // 혈압 값 파싱 (SFLOAT 형식)
    final systolic = SFloatParser.parseSFloat(
      data[offset] | (data[offset + 1] << 8),
    );
    offset += _sfloatSize;

    final high = systolic.round();

    final diastolic = SFloatParser.parseSFloat(
      data[offset] | (data[offset + 1] << 8),
    );
    offset += _sfloatSize;

    final low = diastolic.round();

    final _ = SFloatParser.parseSFloat(data[offset] | (data[offset + 1] << 8));
    offset += _sfloatSize;

    // Timestamp 파싱 (선택)
    DateTime timestamp = DateTime.now();
    if (flags.hasTimestamp && data.length >= offset + _timestampSize) {
      timestamp = _parseTimestamp(data, offset);
      offset += _timestampSize;
    }

    // Pulse Rate 파싱 (선택)
    double? pulseRate;
    if (flags.hasPulseRate && data.length >= offset + _sfloatSize) {
      pulseRate = SFloatParser.parseSFloat(
        data[offset] | (data[offset + 1] << 8),
      );
      offset += _sfloatSize;
    }

    final pluse = pulseRate != null ? pulseRate.round() : 0;

    // User ID 파싱 (선택, 현재는 사용하지 않음)
    if (flags.hasUserId && data.length >= offset + 1) {
      // int userId = data[offset];
      offset += 1;
    }

    // Measurement Status 파싱 (선택, 현재는 사용하지 않음)
    if (flags.hasStatus && data.length >= offset + 2) {
      // int status = data[offset] | (data[offset + 1] << 8);
      offset += 2;
    }

    return Bp(
      dataDt: timestamp,
      high: high,
      low: low,
      pulse: pluse,
      memo: '',
      measurementType: MEASUREMENT_TYPE.BT.code,
    );
  }

  // ========================================
  // Private Methods
  // ========================================

  /// Flags 바이트 파싱
  ///
  /// [flagsByte]: Flags 바이트
  /// Returns: 파싱된 Flags 정보
  static _BloodPressureFlags _parseFlags(int flagsByte) {
    return _BloodPressureFlags(
      isKpa: (flagsByte & BluetoothConstants.flagUnitKpa) != 0,
      hasTimestamp: (flagsByte & BluetoothConstants.flagTimestampPresent) != 0,
      hasPulseRate: (flagsByte & BluetoothConstants.flagPulseRatePresent) != 0,
      hasUserId: (flagsByte & BluetoothConstants.flagUserIdPresent) != 0,
      hasStatus: (flagsByte & BluetoothConstants.flagStatusPresent) != 0,
    );
  }

  /// Timestamp 파싱
  ///
  /// Format (7 bytes):
  /// - Year (2 bytes, Little Endian)
  /// - Month (1 byte)
  /// - Day (1 byte)
  /// - Hour (1 byte)
  /// - Minute (1 byte)
  /// - Second (1 byte)
  ///
  /// [data]: 전체 데이터 배열
  /// [offset]: Timestamp 시작 위치
  /// Returns: 파싱된 DateTime
  static DateTime _parseTimestamp(List<int> data, int offset) {
    final year = data[offset] | (data[offset + 1] << 8);
    final month = data[offset + 2];
    final day = data[offset + 3];
    final hour = data[offset + 4];
    final minute = data[offset + 5];
    final second = data[offset + 6];

    try {
      return DateTime(year, month, day, hour, minute, second);
    } catch (e) {
      return DateTime.now();
    }
  }
}

// ========================================
// Private Helper Classes
// ========================================

/// Blood Pressure Measurement Flags 정보
class _BloodPressureFlags {
  final bool isKpa;
  final bool hasTimestamp;
  final bool hasPulseRate;
  final bool hasUserId;
  final bool hasStatus;

  _BloodPressureFlags({
    required this.isKpa,
    required this.hasTimestamp,
    required this.hasPulseRate,
    required this.hasUserId,
    required this.hasStatus,
  });
}
