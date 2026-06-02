import 'dart:ui';

import 'package:meditouch/core/theme/app_assets.dart';

enum HEALTH_DATA_TYPE {
  BP('혈압', 101);

  final String label;
  final int code;

  const HEALTH_DATA_TYPE(this.label, this.code);
}

enum BP_STATUS {
  NORMAL('정상혈압', Color(0xFF7DBA68), 1),
  ONE('주의혈압', Color(0xFFDFCD5A), 2),
  TWO('전고혈압', Color(0xFFECB150), 3),
  THREE('고혈압1기', Color(0xFFC2503D), 4),
  FOUR('고혈압2기', Color(0xFFA52648), 5);

  final String label;
  final Color color;

  final int code;

  const BP_STATUS(this.label, this.color, this.code);

  static BP_STATUS fromValues({
    required int high, // 수축기
    required int low, // 이완기
  }) {
    final byHigh = _fromSystolic(high);
    final byLow = _fromDiastolic(low);

    return byHigh.code >= byLow.code ? byHigh : byLow;
  }

  static BP_STATUS _fromSystolic(int high) {
    if (high < 120) {
      return BP_STATUS.NORMAL;
    } else if (high <= 129) {
      return BP_STATUS.ONE;
    } else if (high <= 139) {
      return BP_STATUS.TWO;
    } else if (high <= 159) {
      return BP_STATUS.THREE;
    } else {
      return BP_STATUS.FOUR;
    }
  }

  static BP_STATUS _fromDiastolic(int low) {
    if (low < 80) {
      return BP_STATUS.NORMAL;
    } else if (low <= 84) {
      return BP_STATUS.ONE;
    } else if (low <= 89) {
      return BP_STATUS.TWO;
    } else if (low <= 99) {
      return BP_STATUS.THREE;
    } else {
      return BP_STATUS.FOUR;
    }
  }
}

enum DIFF_MEASURE_STATE {
  NORMAL,
  UP,
  DOWN;

  /// int 비교: curr - prev
  static DIFF_MEASURE_STATE diffStateFromInt({
    required int prev,
    required int curr,
  }) {
    final diff = curr - prev;
    return _fromDiffValue(diff.toDouble());
  }

  /// double 비교: curr - prev
  static DIFF_MEASURE_STATE diffStateFromDouble({
    required double prev,
    required double curr,
  }) {
    final diff = curr - prev;
    return _fromDiffValue(diff);
  }

  /// 공통 비교 로직
  static DIFF_MEASURE_STATE _fromDiffValue(double diff) {
    if (diff == 0) {
      return DIFF_MEASURE_STATE.NORMAL;
    } else if (diff > 0) {
      return DIFF_MEASURE_STATE.UP;
    } else {
      return DIFF_MEASURE_STATE.DOWN;
    }
  }
}

enum SOCIAL {
  KAKAO('카카오', 302),
  GOOGLE('구글', 303);
  // NAVER('네이버', 301);
  // APPLE('APPLE', 304);

  final String label;
  final int code;

  const SOCIAL(this.label, this.code);

  static SOCIAL? socialFromCode(int code) {
    for (final s in SOCIAL.values) {
      if (s.code == code) return s;
    }
    return null;
  }

  static String getIconAsset(SOCIAL s) => switch (s) {
    // SOCIAL.NAVER => AppAssets.iconsNaver,
    SOCIAL.KAKAO => AppAssets.iconsKakao,
    SOCIAL.GOOGLE => AppAssets.iconsGoogle,
    // SOCIAL.APPLE => "",
  };
}

enum MEASUREMENT_TYPE {
  BT('모바일앱 측정', 201),
  WT('수기정보 입력', 202),
  MTM('메디터치 측정', 203);

  final String label;
  final int code;

  const MEASUREMENT_TYPE(this.label, this.code);

  static MEASUREMENT_TYPE? measurementTypeFromCode(int code) {
    for (final s in MEASUREMENT_TYPE.values) {
      if (s.code == code) return s;
    }
    return null;
  }

  static String getIconAsset(MEASUREMENT_TYPE s) => switch (s) {
    MEASUREMENT_TYPE.BT => 'assets/icons/app-symbol_measurement.svg',
    MEASUREMENT_TYPE.WT => AppAssets.iconsPenBold,
    MEASUREMENT_TYPE.MTM => 'assets/icons/mtm.svg',
  };

  static Color getIconColor(MEASUREMENT_TYPE s) => switch (s) {
    MEASUREMENT_TYPE.BT => const Color(0xFF227EFF),
    MEASUREMENT_TYPE.WT => const Color(0xFF505050),
    MEASUREMENT_TYPE.MTM => const Color(0xFFB2D7FF),
  };
}

class Config {
  /// 개발 테스트 단계에서는 하드코딩 추후 .env&.ini 파일로 관리  설정파일은 원격 전송 X
  // 네이버클라우드 도메인 주소
  static const String BASE_URL = 'https://mta-dev.novel8.kr';
  // 로컬 환경
  // static const String BASE_URL = "http://192.168.0.41:8080";
  static const Duration TIME_OUT = Duration(seconds: 30);
  static const Duration REFRESH_TIME = Duration(minutes: 5);
  static const bool ENABLE_LOG_REQUEST_INFO = true;
  static const String DB_NAME = 'meditouch.db';

  /// 로컬 DB에 유지할 최대 레코드 수.
  /// 이 개수를 초과하면 가장 오래된 데이터부터 삭제한다.
  static const int DB_LIMIT = 500;
}
