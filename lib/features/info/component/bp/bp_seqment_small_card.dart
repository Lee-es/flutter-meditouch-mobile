import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/theme/app_text_styles.dart';

import 'package:meditouch/features/info/component/range_segment_bar.dart';

import 'package:meditouch/features/info/component/base_info_small_card.dart';

class BpSegmentSmallCard extends BaseInfoSmallCard {
  const BpSegmentSmallCard({super.key, required this.bpStatus});

  final BP_STATUS? bpStatus;

  @override
  Widget buildChildren(BuildContext context) {
    return SizedBox(
      width: 110.w,
      height: 64.h,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            bpStatus?.label ?? '-',
            style: AppTextStyles.smallCardMeasureStatus(
              color: bpStatus?.color ?? Colors.black,
            ),
          ),
          SizedBox(height: 12.h),
          RangeSegmentBar(
            colors: BP_STATUS.values.map((e) => e.color).toList(),
            indicatorSegment: bpStatus?.code ?? 1,
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
