import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/features/home/component/card/base_home_card.dart';
import 'package:meditouch/features/home/component/card/sub_diff_measure.dart';
import 'package:meditouch/features/home/component/card/sub_title_card.dart';

import 'package:meditouch/features/home/component/card/sub_measure.dart';
import 'package:meditouch/features/home/component/card/sub_measure_label.dart';

class HsHomeCard extends BaseHomeCard {
  HsHomeCard({super.key})
    : super(
        onPressed: () {},
        minWidth: 327.w,
        maxWidth: 327.w,
        minHeight: 115.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        radius: 16.0,
      );
  // required Bp prev,
  // required Bp curr,
  // required VoidCallback onPressed,
  // }) : _dateText = DateFormat('yyyy.MM.dd').format(prev.dataDt),
  //       _status = prev.status,
  //       _heightText = prev.height.toString(),
  //       _weightText = prev.weight.toString(),
  //       _bmiText = prev.bmi.toString(),
  //       _heightDiffText = (prev.height - curr.height).abs().toString(),
  //       _diffheightState = DIFF_MEASURE_STATE.diffStateFromInt(
  //         prev: prev.height,
  //         curr: curr.height,
  //       ),
  //       _weightDiffText = (prev.weight - curr.weight).abs().toString(),
  //       _diffweightState = DIFF_MEASURE_STATE.diffStateFromInt(
  //         prev: prev.weight,
  //         curr: curr.weight,
  //       ),
  //       _bmiDiffText = (prev.bmi - curr.bmi).abs().toString(),
  //       _diffbmiState = DIFF_MEASURE_STATE.diffStateFromInt(
  //         prev: prev.bmi,
  //         curr: curr.bmi,
  //       ),
  //       super(
  //       onPressed: onPressed,
  //       minWidth: 327.w,
  //       maxWidth: 327.w,
  //       minHeight: 115.h,
  //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
  //       radius: 16.0,
  //     );

  // final String _dateText;
  // final BP_STATUS _status;
  // final String _heightText;
  // final String _weightText;
  // final String _bmiText;
  // final String _heightDiffText;
  // final String _weightDiffText;
  // final String _bmiDiffText;
  // final DIFF_MEASURE_STATE _diffheightState;
  // final DIFF_MEASURE_STATE _diffweightState;
  // final DIFF_MEASURE_STATE _diffbmiState;

  @override
  List<Widget> buildChildren(BuildContext context) {
    return [
      SubTitleCard(
        title: '신장체중',
        chipColor: const Color(0xFFe5621c),
        chipLabel: '1단계 비만',
        icon: 'assets/icons/hs_home_card.svg',
        date: '2025.12.01',
      ),
      SizedBox(height: 6.h),
      Row(
        children: [
          SubMeasureLabel(text: '신장'),
          Spacer(),
          SubMeasureLabel(text: '체중'),
          Spacer(),
          SubMeasureLabel(text: 'BMI'),
        ],
      ),
      SizedBox(height: 4.h),

      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SubMeasure(value: '177', unit: 'cm'),
          const Spacer(),
          SubMeasure(value: '85', unit: 'kg'),
          const Spacer(),
          SubMeasure(value: '27', unit: 'kg/m²'),
        ],
      ),
      SizedBox(height: 6.h),

      Row(
        children: [
          SubDiffMeasure(state: DIFF_MEASURE_STATE.NORMAL, text: '0 cm'),
          const Spacer(),
          SubDiffMeasure(state: DIFF_MEASURE_STATE.NORMAL, text: '0 kg'),
          const Spacer(),
          SubDiffMeasure(state: DIFF_MEASURE_STATE.NORMAL, text: '0 kg/m²'),
        ],
      ),
    ];
  }
}
