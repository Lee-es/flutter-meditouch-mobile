import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

/**
 *  공용 취소 Button
 * **/
class ButtonCancel extends StatelessWidget {
  const ButtonCancel({
    super.key,
    required this.text,
    this.enabled = true,
    this.onPressed,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 327.w,
      height: 60.h,
      child: FilledButton(
        onPressed: enabled ? onPressed : null,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.buttonCancelEnable,
          disabledBackgroundColor: AppColors.buttonDisable,
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
        child: Text(text, style: AppTextStyles.buttonCancel),
      ),
    );
  }
}
