import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class SubMeasureLabel extends StatelessWidget {
  const SubMeasureLabel({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90.w,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.homeCardLable,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
