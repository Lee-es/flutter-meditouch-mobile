import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class SubDiffMeasure extends StatelessWidget {
  const SubDiffMeasure({super.key, required this.state, required this.text});

  final DIFF_MEASURE_STATE state;
  final String text;

  @override
  Widget build(BuildContext context) {
    // 고정 색상
    final Color color = switch (state) {
      DIFF_MEASURE_STATE.UP => AppColors.textSalmon,
      DIFF_MEASURE_STATE.NORMAL => AppColors.textCloudyGray,
      DIFF_MEASURE_STATE.DOWN => AppColors.textCornflowerBlue,
    };

    // 아이콘 경로 (normal은 표시 안 함)
    final String? iconAsset = switch (state) {
      DIFF_MEASURE_STATE.UP => AppAssets.iconsPolygonUp,
      DIFF_MEASURE_STATE.NORMAL => null,
      DIFF_MEASURE_STATE.DOWN => AppAssets.iconsPolygonDown,
    };

    return SizedBox(
      width: 90.w,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconAsset != null)
              SvgPicture.asset(
                iconAsset,
                width: 8.w,
                height: 8.w,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
            if (iconAsset != null) SizedBox(width: 4.w),
            Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.diffMeasure(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
