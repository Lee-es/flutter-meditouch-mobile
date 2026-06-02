import 'package:flutter/material.dart';
import 'package:meditouch/config/config.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/features/info/component/base_guidance_panel.dart';

import 'package:meditouch/core/theme/app_theme.dart';

class BpGuidePanel extends BaseGuidePanel {
  const BpGuidePanel({super.key, this.status});

  final BP_STATUS? status;

  @override
  Widget buildBody(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 15),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: l10n.bpGuideOne,
                  style: AppTextStyles.measureGuid(),
                ),
                TextSpan(
                  text: l10n.bpGuideTwo,
                  style: AppTextStyles.measureGuid(color: AppColors.textBlue),
                ),
                TextSpan(
                  text: l10n.bpGuideThree,
                  style: AppTextStyles.measureGuid(),
                ),
              ],
            ),
            maxLines: 1,
          ),
        ),
        const SizedBox(height: 15),
        if (status != null)
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: l10n.bpGuideFour,
                  style: AppTextStyles.measureGuid(),
                ),
                TextSpan(
                  text: status!.label,
                  style: AppTextStyles.measureGuid(color: status!.color),
                ),
                TextSpan(
                  text: l10n.bpGuideFive,
                  style: AppTextStyles.measureGuid(),
                ),
              ],
            ),
          ),
        const SizedBox(height: 15),
      ],
    );
  }
}
