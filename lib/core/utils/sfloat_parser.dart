/// sfloat_parser.dart
///
/// IEEE 11073-20601 SFLOAT 형식 파서
///
/// 이 파일은 BLE Health Device Profile에서 사용하는 16비트 부동소수점 형식(SFLOAT)을
/// Dart의 double 타입으로 변환하는 유틸리티를 제공합니다.
///
/// SFLOAT 형식:
/// - 총 16비트 (2바이트)
/// - 상위 4비트: 지수 (Exponent, 부호 있는 정수)
/// - 하위 12비트: 가수 (Mantissa, 부호 있는 정수)
/// - 실제 값 = Mantissa × 10^Exponent
///
/// 특수 값:
/// - 0x07FF: NaN (Not a Number)
/// - 0x0800: NRes (Not at this Resolution)
/// - 0x07FE: +Infinity
/// - 0x0802: -Infinity
/// - 0x0801: Reserved

import 'dart:math';

/// SFLOAT 파서 클래스
///
/// IEEE 11073-20601 표준의 16비트 부동소수점 형식을 파싱합니다.
class SFloatParser {
  // Private constructor to prevent instantiation
  SFloatParser._();

  // ========================================
  // Special Values (SFLOAT Format)
  // ========================================

  /// NaN (Not a Number)
  static const int _valueNaN = 0x07FF;

  /// NRes (Not at this Resolution)
  static const int _valueNRes = 0x0800;

  /// Positive Infinity
  static const int _valuePositiveInfinity = 0x07FE;

  /// Negative Infinity
  static const int _valueNegativeInfinity = 0x0802;

  /// Reserved value
  static const int _valueReserved = 0x0801;

  // ========================================
  // Bit Masks
  // ========================================

  /// Mantissa 추출 마스크 (하위 12비트)
  static const int _mantissaMask = 0x0FFF;

  /// Mantissa 부호 비트 (12번째 비트)
  static const int _mantissaSignBit = 0x0800;

  /// Mantissa 2의 보수 계산용 마스크
  static const int _mantissaComplement = 0x1000;

  /// Exponent 추출 마스크 (상위 4비트)
  static const int _exponentMask = 0x0F;

  /// Exponent 부호 비트 (4번째 비트)
  static const int _exponentSignBit = 0x08;

  /// Exponent 2의 보수 계산용 마스크
  static const int _exponentComplement = 0x10;

  // ========================================
  // Public Methods
  // ========================================

  /// SFLOAT 값을 double로 변환
  ///
  /// [value]: 16비트 SFLOAT 값 (0x0000 ~ 0xFFFF)
  /// Returns: 변환된 double 값
  ///
  /// 예제:
  /// ```dart
  /// int sfloatValue = 0x04E2; // 1250 × 10^0 = 1250
  /// double result = SFloatParser.parseSFloat(sfloatValue);
  /// print(result); // 1250.0
  ///
  /// sfloatValue = 0x0078; // 120 × 10^0 = 120
  /// result = SFloatParser.parseSFloat(sfloatValue);
  /// print(result); // 120.0
  ///
  /// sfloatValue = 0xFF6A; // 106 × 10^(-1) = 10.6
  /// result = SFloatParser.parseSFloat(sfloatValue);
  /// print(result); // 10.6
  /// ```
  static double parseSFloat(int value) {
    // 특수 값 처리
    if (value == _valueNaN || value == _valueNRes || value == _valueReserved) {
      return double.nan;
    } else if (value == _valuePositiveInfinity) {
      return double.infinity;
    } else if (value == _valueNegativeInfinity) {
      return double.negativeInfinity;
    }

    // Mantissa 추출 (하위 12비트)
    int mantissa = value & _mantissaMask;

    // Mantissa 부호 처리 (12비트 2의 보수)
    if ((mantissa & _mantissaSignBit) != 0) {
      mantissa = -((_mantissaComplement - mantissa) & _mantissaMask);
    }

    // Exponent 추출 (상위 4비트)
    int exponent = (value >> 12) & _exponentMask;

    // Exponent 부호 처리 (4비트 2의 보수)
    if ((exponent & _exponentSignBit) != 0) {
      exponent = -((_exponentComplement - exponent) & _exponentMask);
    }

    // 최종 값 계산: Mantissa × 10^Exponent
    return (mantissa * pow(10, exponent)).toDouble();
  }

  /// 2바이트 배열에서 SFLOAT 값 추출 및 변환
  ///
  /// [bytes]: 2바이트 배열 (Little Endian)
  /// Returns: 변환된 double 값
  ///
  /// 예제:
  /// ```dart
  /// List<int> bytes = [0x78, 0x00]; // Little Endian: 0x0078
  /// double result = SFloatParser.parseSFloatFromBytes(bytes);
  /// print(result); // 120.0
  /// ```
  static double parseSFloatFromBytes(List<int> bytes) {
    if (bytes.length != 2) {
      throw ArgumentError('SFLOAT requires exactly 2 bytes');
    }

    // Little Endian: 첫 번째 바이트가 하위 바이트
    final value = bytes[0] | (bytes[1] << 8);
    return parseSFloat(value);
  }

  /// double 값을 SFLOAT로 변환 (근사값)
  ///
  /// [value]: 변환할 double 값
  /// Returns: SFLOAT 형식의 16비트 정수
  ///
  /// 주의: 완벽한 역변환이 아닐 수 있으며, 근사값을 반환합니다.
  ///
  /// 예제:
  /// ```dart
  /// int sfloat = SFloatParser.toSFloat(120.0);
  /// print(sfloat.toRadixString(16)); // 0x78 (120 × 10^0)
  /// ```
  static int toSFloat(double value) {
    if (value.isNaN) {
      return _valueNaN;
    } else if (value.isInfinite) {
      return value.isNegative ? _valueNegativeInfinity : _valuePositiveInfinity;
    }

    // 적절한 지수와 가수 찾기
    int exponent = 0;
    double scaledValue = value;

    // 가수가 12비트 범위에 들어오도록 조정
    while (scaledValue.abs() >= 2048 && exponent < 7) {
      scaledValue /= 10;
      exponent++;
    }

    while (scaledValue.abs() < 204.8 && exponent > -8) {
      scaledValue *= 10;
      exponent--;
    }

    int mantissa = scaledValue.round();

    // Mantissa가 범위를 벗어나면 조정
    if (mantissa < -2048) mantissa = -2048;
    if (mantissa > 2047) mantissa = 2047;

    // Mantissa를 12비트로 변환 (2의 보수)
    final int mantissaBits = mantissa >= 0
        ? mantissa
        : (_mantissaComplement + mantissa) & _mantissaMask;

    // Exponent를 4비트로 변환 (2의 보수)
    final int exponentBits = exponent >= 0
        ? exponent
        : (_exponentComplement + exponent) & _exponentMask;

    // SFLOAT 값 조합
    return (exponentBits << 12) | mantissaBits;
  }
}
