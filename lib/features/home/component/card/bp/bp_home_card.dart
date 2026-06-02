import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/features/home/component/card/base_home_card.dart';
import 'package:meditouch/features/home/component/card/home_empty_card.dart';
import 'package:meditouch/features/home/component/card/sub_diff_measure.dart';
import 'package:meditouch/features/home/component/card/sub_title_card.dart';

import 'package:meditouch/core/utils/cast.dart';
import 'package:meditouch/providers/bp_notifier.dart';
import 'package:meditouch/features/home/component/card/sub_measure.dart';
import 'package:meditouch/features/home/component/card/sub_measure_label.dart';

class BpHomeCard extends BaseHomeCard {
  BpHomeCard({
    super.key,
    required BpLatestPair latestPairOrNull,
    required super.onPressed,
  }) : _dateText = Cast.formatDateTime(latestPairOrNull.curr.dataDt),
       _status = latestPairOrNull.curr.status,
       _highText = latestPairOrNull.curr.high.toString(),
       _lowText = latestPairOrNull.curr.low.toString(),
       _pulseText = latestPairOrNull.curr.pulse.toString(),
       _highDiffText = (latestPairOrNull.curr.high - latestPairOrNull.prev.high)
           .abs()
           .toString(),
       _diffHighState = DIFF_MEASURE_STATE.diffStateFromInt(
         prev: latestPairOrNull.prev.high,
         curr: latestPairOrNull.curr.high,
       ),
       _lowDiffText = (latestPairOrNull.curr.low - latestPairOrNull.prev.low)
           .abs()
           .toString(),
       _diffLowState = DIFF_MEASURE_STATE.diffStateFromInt(
         prev: latestPairOrNull.prev.low,
         curr: latestPairOrNull.curr.low,
       ),
       _pulseDiffText =
           (latestPairOrNull.curr.pulse - latestPairOrNull.prev.pulse)
               .abs()
               .toString(),
       _diffPulseState = DIFF_MEASURE_STATE.diffStateFromInt(
         prev: latestPairOrNull.prev.pulse,
         curr: latestPairOrNull.curr.pulse,
       ),
       super(
         minWidth: 327.w,
         maxWidth: 327.w,
         minHeight: 115.h,
         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
         radius: 16.0,
       );

  final String _dateText;
  final BP_STATUS _status;
  final String _highText;
  final String _lowText;
  final String _pulseText;
  final String _highDiffText;
  final String _lowDiffText;
  final String _pulseDiffText;
  final DIFF_MEASURE_STATE _diffHighState;
  final DIFF_MEASURE_STATE _diffLowState;
  final DIFF_MEASURE_STATE _diffPulseState;

  static const String _title = '혈압';
  static const String _icon = AppAssets.iconsBpHomeCard;

  static Widget buildCard({
    required BpLatestPair? pair,
    required VoidCallback onPressed,
  }) {
    if (pair == null) {
      // 데이터가 전혀 없을 때 플레이스홀더 카드
      return HomeEmptyCard(onPressed: onPressed, title: _title, icon: _icon);
    }

    // 정상 데이터가 있을 때 기본 카드
    return BpHomeCard(latestPairOrNull: pair, onPressed: onPressed);
  }

  @override
  List<Widget> buildChildren(BuildContext context) {
    final l10n = context.l10n;
    return [
      SubTitleCard(
        title: l10n.bp,
        chipColor: _status.color,
        chipLabel: _status.label,
        icon: AppAssets.iconsBpHomeCard,
        date: _dateText,
      ),
      SizedBox(height: 6.h),
      Row(
        children: [
          SubMeasureLabel(text: l10n.bpHigh),
          const Spacer(),
          SubMeasureLabel(text: l10n.bpLow),
          const Spacer(),
          SubMeasureLabel(text: l10n.pulse),
        ],
      ),
      SizedBox(height: 4.h),

      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SubMeasure(value: _highText, unit: l10n.bpUnit),
          const Spacer(),
          SubMeasure(value: _lowText, unit: l10n.bpUnit),
          const Spacer(),
          SubMeasure(value: _pulseText, unit: l10n.pulseUnit),
        ],
      ),
      SizedBox(height: 6.h),

      Row(
        children: [
          SubDiffMeasure(
            state: _diffHighState,
            text: '$_highDiffText ${l10n.bpUnit}',
          ),
          const Spacer(),
          SubDiffMeasure(
            state: _diffLowState,
            text: '$_lowDiffText ${l10n.bpUnit}',
          ),
          const Spacer(),
          SubDiffMeasure(
            state: _diffPulseState,
            text: '$_pulseDiffText ${l10n.pulseUnit}',
          ),
        ],
      ),
    ];
  }
}
