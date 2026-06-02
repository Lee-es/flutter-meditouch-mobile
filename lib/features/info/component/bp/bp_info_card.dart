import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/make_box_icon.dart';
import 'package:meditouch/features/info/component/base_measure_card.dart';

import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/core/utils/cast.dart';
import 'package:meditouch/data/model/bp.dart';

class BpInfoCard extends BaseMeasureCard {
  BpInfoCard({
    super.key,
    required Bp data,
    void Function(BuildContext context)? onTapMemo,
  }) : _dateText = Cast.formatInfoDateTime(data.dataDt),
       _status = data.status,
       _high = data.high,
       _low = data.low,
       _pulseText = data.pulse.toString(),
       _memoText = data.memo,
       _measurementType =
           MEASUREMENT_TYPE.measurementTypeFromCode(data.measurementType) ??
           MEASUREMENT_TYPE.WT,
       _onTapMemo = onTapMemo,
       super(
         minWidth: 327.w,
         maxWidth: 327.w,
         minHeight: 140.h,
         padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
         radius: 16.0,
       );

  final String _dateText;
  final BP_STATUS _status;
  final int _high;
  final int _low;
  final String _pulseText;
  final String _memoText;
  final MEASUREMENT_TYPE _measurementType;
  final void Function(BuildContext context)? _onTapMemo;

  @override
  List<Widget> buildChildren(BuildContext context) {
    final l10n = context.l10n;
    return [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _status.label,
            style: AppTextStyles.infoCardMeasureStatus(color: _status.color),
          ),
          Text(_dateText, style: AppTextStyles.dateTime),
        ],
      ),
      SizedBox(height: 12.h),
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '${l10n.bpHighLow(_high, _low)} ',
                      style: AppTextStyles.infoCardValue,
                    ),
                    Text(l10n.bpUnit, style: AppTextStyles.infoCardUnit),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('$_pulseText ', style: AppTextStyles.infoCardValue),
                    Text(l10n.pulseUnit, style: AppTextStyles.infoCardUnit),
                  ],
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  makeBoxIcon(
                    width: 16,
                    height: 16,
                    circular: 4,
                    color: MEASUREMENT_TYPE.getIconColor(_measurementType),
                    iconPath: MEASUREMENT_TYPE.getIconAsset(_measurementType),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _measurementType.label,
                    style: AppTextStyles.infoMeasurementType,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      SizedBox(height: 12.h),
      InkWell(
        onTap: _onTapMemo == null ? null : () => _onTapMemo(context),
        child: _MemoBox(
          text: _memoText,
          currentLength: _memoText.length,
          maxLength: 50,
        ),
      ),
    ];
  }
}

// 메모 박스
class _MemoBox extends StatelessWidget {
  const _MemoBox({
    required this.text,
    required this.currentLength,
    required this.maxLength,
  });

  final String text;
  final int currentLength;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              style: AppTextStyles.infoCardUnit,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$currentLength/$maxLength',
            style: AppTextStyles.infoMeasurementType,
          ),
        ],
      ),
    );
  }
}
