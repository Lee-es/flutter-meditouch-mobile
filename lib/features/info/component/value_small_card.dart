import 'package:flutter/material.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/make_box_icon.dart';
import 'package:meditouch/features/info/component/base_info_small_card.dart';

class ValueSmallCard extends BaseInfoSmallCard {
  const ValueSmallCard({
    super.key,
    required this.iconColor,
    required this.icon,
    required this.value,
    required this.unit,
    required this.label,
  });

  final Color iconColor;
  final String icon;
  final String value;
  final String unit;
  final String label;

  @override
  Widget buildChildren(BuildContext context) {
    return Stack(
      children: [
        makeBoxIcon(
          width: 38,
          height: 38,
          circular: 12,
          color: iconColor,
          iconPath: icon,
        ),
        Positioned(
          right: 0,
          bottom: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$value ',
                      style: AppTextStyles.smallCardValue,
                    ),
                    TextSpan(text: unit, style: AppTextStyles.smallCardUnit),
                  ],
                ),
                textAlign: TextAlign.right,
              ),
              Text(label, style: AppTextStyles.smallCardLabel),
            ],
          ),
        ),
      ],
    );
  }
}
