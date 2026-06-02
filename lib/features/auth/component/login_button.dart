import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.social,
    required this.onPressed,
    this.lastLoginType,
  });

  final VoidCallback? onPressed;
  final SOCIAL social;

  final SOCIAL? lastLoginType;
  @override
  Widget build(BuildContext context) {

    final bool isLastLogin = lastLoginType != null && lastLoginType == social;
    return Column(
      children: [
        SizedBox(
          width: 327.w, // 고정 너비
          height: 60.h, // 고정 높이
          child: Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(16.r),
              child: Ink(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.backgroundGray,
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 28.r,
                          height: 28.r,
                          child: SvgPicture.asset(
                            SOCIAL.getIconAsset(social),
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Text(
                          '${social.label} 로그인',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.buttonLabelBlackText,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (isLastLogin) ...[
          SizedBox(height: 8.h),
          Text(
            '최근 ${social.label}로 로그인했어요.',
            style: const TextStyle(
              color: AppColors.textCloudyGray,
              fontSize: 12,
              fontFamily: AppTextStyles.FONT_FAMILY,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ],
    );
  }
}
