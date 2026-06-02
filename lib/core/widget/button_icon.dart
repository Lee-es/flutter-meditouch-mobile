import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ButtonIcon extends StatelessWidget {
  const ButtonIcon({
    super.key,
    required this.icon,
    required this.width,
    required this.height,
    required this.onPressed,
  });

  final int width;
  final int height;
  final String icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      constraints: BoxConstraints.tightFor(width: width.w, height: height.h),
      onPressed: onPressed,
      icon: SvgPicture.asset(
        icon,
        width: width.w,
        height: height.h,
        // 색을 바꾸고 싶다면 color가 아니라 colorFilter 사용:
        // colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      ),
    );
  }
}
