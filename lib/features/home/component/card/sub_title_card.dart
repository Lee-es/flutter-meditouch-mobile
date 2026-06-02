import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import 'package:meditouch/core/theme/app_theme.dart';

class SubTitleCard extends StatelessWidget {
  const SubTitleCard({super.key,
    required this.title,
    required this.chipColor,
    required this.chipLabel,
    required this.icon,
    required this.date,
  });

  final String title;
  final Color chipColor;
  final String chipLabel;
  final String icon;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(width: 24.w, height: 24.w, child: SvgPicture.asset(icon)),
            SizedBox(width: 6.w),
            Text(title, style: AppTextStyles.homeCardTitle),
            SizedBox(width: 8.w),
            _StatusChip(color: chipColor, label: chipLabel),
          ],
        ),
        const Spacer(),
        Expanded(
          child: Text(
            date,
            style: AppTextStyles.dateTime,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final Color background = color.withValues(alpha: 0.25); // 연한 배경

    return Container(
      height: 18.h,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.homeCardMeasureStatus(color: color),
      ),
    );
  }
}
