import 'package:flutter/cupertino.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class AppTextStyles {
  AppTextStyles._();

  static const String FONT_FAMILY = 'Pretendard';

  static const TextStyle titleWhite = TextStyle(
    color: AppColors.textWhite,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  static const TextStyle titleBlack = TextStyle(
    color: AppColors.textBlack,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  static const TextStyle titleBlue = TextStyle(
    color: AppColors.textBlue,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  static const TextStyle dateTime = TextStyle(
    color: AppColors.textGray,
    fontSize: 10,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle sizeTenWhite = TextStyle(
    color: AppColors.textWhite,
    fontSize: 10,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  static const TextStyle size16White = TextStyle(
    color: AppColors.textWhite,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );
  static const TextStyle dateTimeTitle = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  static const TextStyle buttonConfirm = TextStyle(
    color: AppColors.textWhite,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  static const TextStyle buttonCancel = TextStyle(
    color: AppColors.textBlue,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  /// 측정값 TextStyle 예: 혈압,신장 체중 값
  static const TextStyle homeCardValue = TextStyle(
    color: AppColors.textBlack,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  /// 단위 TextStyle 예: kg,mmHg
  static const TextStyle homeCardUnit = TextStyle(
    color: AppColors.textGray,
    fontSize: 14,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle homeCardTitle = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
  );

  static const TextStyle homeCardLable = TextStyle(
    color: AppColors.textGray,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle inputFiled = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputValueTitle = TextStyle(
    color: AppColors.textGray,
    fontSize: 18,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  static const TextStyle inputValueUnit = TextStyle(
    color: AppColors.textGray,
    fontSize: 14,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputHint = TextStyle(
    color: AppColors.textCloudyGray,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputSiteIdTitle = TextStyle(
    color: AppColors.textCloudyGray,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputSiteIdTemp = TextStyle(
    color: AppColors.textCloudyGray,
    fontSize: 8,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputSiteSumaly = TextStyle(
    color: AppColors.textCloudyGray,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle inputErrorText = TextStyle(
    color: AppColors.textRed,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle buttonLabelBlackText = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.25,
  );

  /// 측정값 TextStyle 예: 혈압,신장 체중 값
  static const TextStyle smallCardValue = TextStyle(
    color: AppColors.textBlack,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  /// 단위 TextStyle 예: kg,mmHg
  static const TextStyle smallCardUnit = TextStyle(
    color: AppColors.textGray,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  /// 단위 TextStyle 예: kg,mmHg
  static const TextStyle smallCardLabel = TextStyle(
    color: AppColors.textGray,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static TextStyle measureGuid({Color color = AppColors.textGray}) {
    return TextStyle(
      color: color,
      fontSize: 16,
      fontFamily: FONT_FAMILY,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
    );
  }

  static TextStyle diffMeasure({required Color color}) {
    return TextStyle(
      color: color,
      fontSize: 10,
      fontFamily: FONT_FAMILY,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.25,
    );
  }

  static TextStyle smallCardMeasureStatus({required Color color}) {
    return TextStyle(
      color: color,
      fontSize: 20,
      fontFamily: FONT_FAMILY,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.25,
    );
  }

  static TextStyle homeCardMeasureStatus({required Color color}) {
    return TextStyle(
      color: color,
      fontSize: 10,
      fontFamily: FONT_FAMILY,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
    );
  }

  static TextStyle infoCardMeasureStatus({required Color color}) {
    return TextStyle(
      color: color,
      fontSize: 16,
      fontFamily: FONT_FAMILY,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
    );
  }

  static const TextStyle infoCardValue = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  /// 단위 TextStyle 예: kg,mmHg
  static const TextStyle infoCardUnit = TextStyle(
    color: AppColors.textGray,
    fontSize: 12,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle infoMeasurementType = TextStyle(
    color: AppColors.textGray,
    fontSize: 10,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle settingTitle = TextStyle(
    color: AppColors.textLightGray,
    fontSize: 14,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle settingLabel = TextStyle(
    color: AppColors.textBlack,
    fontSize: 16,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle settingUserName = TextStyle(
    color: AppColors.textBlack,
    fontSize: 20,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.25,
  );

  static const TextStyle settingSocial = TextStyle(
    color: AppColors.textBlack,
    fontSize: 8,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );

  static const TextStyle termsTitle = TextStyle(
    color: AppColors.textBlack,
    fontSize: 14,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.25,
  );

  static const TextStyle termsBody = TextStyle(
    color: AppColors.textGray,
    fontSize: 14,
    fontFamily: FONT_FAMILY,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  );
}
