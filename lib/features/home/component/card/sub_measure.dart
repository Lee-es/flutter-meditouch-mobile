import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class SubMeasure extends StatelessWidget {
  const SubMeasure({super.key, required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90.w,
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(text: '$value ', style: AppTextStyles.homeCardValue),
            TextSpan(text: unit, style: AppTextStyles.homeCardUnit),
          ],
        ),
      ),
    );
  }
}
