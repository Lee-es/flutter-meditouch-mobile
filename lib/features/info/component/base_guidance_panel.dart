// base_guide_panel.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:meditouch/core/theme/app_theme.dart';

/// 공통 가이드 패널(마진 없음, 가로 고정, 세로 유동, 패딩 고정)
abstract class BaseGuidePanel extends StatelessWidget {
  const BaseGuidePanel({
    super.key,
    this.backgroundColor = AppColors.backgroundWhiteGuide,
    this.radius = 8,
    this.width = 327, // 327.w 고정
    this.clipBehavior = Clip.antiAlias,
    this.boxShadow,
  });

  final Color backgroundColor;
  final double radius; // 8.r
  final double width; // 327.w
  final Clip clipBehavior;
  final List<BoxShadow>? boxShadow;

  /// 자식 콘텐츠를 구현하세요.
  @protected
  Widget buildBody(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Container(
      // 마진 없음
      constraints: BoxConstraints(minWidth: width.w, maxWidth: width.w),
      clipBehavior: clipBehavior,
      decoration: ShapeDecoration(
        color: backgroundColor,
        shadows: boxShadow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      // 패딩 고정: 좌우 25.w / 상하 15.h
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w),
        child: buildBody(context),
      ),
    );
  }
}
