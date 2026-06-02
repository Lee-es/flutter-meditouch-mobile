/// bluetooth_constants.dart
///
/// 블루투스 통신에 사용되는 UUID 및 상수 정의
///
/// 이 파일은 Bluetooth Low Energy (BLE) 통신에 필요한 모든 상수를 중앙에서 관리합니다.
/// - Blood Pressure Service UUID
/// - Current Time Service UUID
/// - 기타 BLE 관련 상수

class BluetoothConstants {
  // Private constructor to prevent instantiation
  BluetoothConstants._();

  // ========================================
  // Blood Pressure Service (BLE Standard)
  // ========================================

  /// Blood Pressure Service UUID (0x1810)
  /// 표준 BLE 혈압 측정 서비스
  static const String bloodPressureServiceUuid = '1810';

  /// Blood Pressure Measurement Characteristic UUID (0x2A35)
  /// 혈압 측정 데이터를 수신하는 특성
  static const String bloodPressureMeasurementCharUuid = '2A35';

  /// Blood Pressure Feature Characteristic UUID (0x2A49)
  /// 혈압계의 기능 정보를 제공하는 특성 (옵션)
  static const String bloodPressureFeatureCharUuid = '2A49';

  // ========================================
  // Current Time Service (BLE Standard)
  // ========================================

  /// Current Time Service UUID (0x1805)
  /// 시간 동기화를 위한 서비스
  static const String currentTimeServiceUuid = '1805';

  /// Current Time Characteristic UUID (0x2A2B)
  /// 현재 시간을 기기에 전송하는 특성
  static const String currentTimeCharUuid = '2A2B';

  // ========================================
  // Device Identification
  // ========================================

  /// Omron 기기를 식별하기 위한 키워드 목록
  /// HEM-7142T2, HEM-7155T 등 다양한 모델 지원
  static const List<String> omronDeviceKeywords = [
    'OMRON',
    'HEM-',
    'HEM',
    'BLESMART',
    'BLEsmart',
    'BP',
  ];

  // ========================================
  // Connection & Timing
  // ========================================

  /// 기기 스캔 타임아웃 (초)
  static const int scanTimeoutSeconds = 15;

  /// 데이터 수신 후 연결 유지 시간 (초)
  static const int dataReceiveDelaySeconds = 1;

  /// 연결 대기 시간 (초)
  static const int connectionWaitSeconds = 3;

  /// 데이터 수신 대기 시간 (초)
  static const int dataWaitSeconds = 2;

  /// 자동 동기화 주기 (초)
  static const int autoSyncIntervalSeconds = 5;

  /// 중복 데이터 방지 시간 간격 (초)
  static const int duplicateDataThresholdSeconds = 1;

  /// 수동 동기화 타임아웃 (초)
  static const int manualSyncTimeoutSeconds = 10;

  // ========================================
  // Data Format Constants
  // ========================================

  /// Blood Pressure Measurement Flags
  static const int flagUnitKpa = 0x01; // kPa 단위 사용 여부
  static const int flagTimestampPresent = 0x02; // 타임스탬프 포함 여부
  static const int flagPulseRatePresent = 0x04; // 맥박수 포함 여부
  static const int flagUserIdPresent = 0x08; // 사용자 ID 포함 여부
  static const int flagStatusPresent = 0x10; // 상태 정보 포함 여부

  /// 단위 문자열
  static const String unitMmHg = 'mmHg';
  static const String unitKpa = 'kPa';

  /// Current Time Format 크기 (바이트)
  static const int currentTimeDataSize = 10;
}
