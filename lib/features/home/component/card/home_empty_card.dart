import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:meditouch/core/extension/l10n_ext.dart';
import 'package:meditouch/features/home/component/card/base_home_card.dart';

import 'package:meditouch/core/theme/app_theme.dart';

class HomeEmptyCard extends BaseHomeCard {
  HomeEmptyCard({
    super.key,
    required this.title,
    required this.icon,
    required super.onPressed,
  }) : super(
         minWidth: 327.w,
         maxWidth: 327.w,
         minHeight: 115.h,
         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
         radius: 16.0,
       );

  final String title;
  final String icon;

  @override
  List<Widget> buildChildren(BuildContext context) {
    final l10n = context.l10n;
    return [
      _EmptyTitleCard(title: title, icon: icon),
      SizedBox(
        height: 80.h,
        child: Center(
          child: Text(
            l10n.empty_label(title),
            style: AppTextStyles.buttonLabelBlackText,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ];
  }
}

class _EmptyTitleCard extends StatelessWidget {
  const _EmptyTitleCard({required this.title, required this.icon});

  final String title;
  final String icon;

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
          ],
        ),
        const Spacer(),
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '추가',
                style: AppTextStyles.buttonLabelBlackText.copyWith(
                  color: AppColors.backgroundBlue,
                  fontSize: 16,
                ),
              ),
              SizedBox(width: 6.w),
              SizedBox(
                width: 18.w,
                height: 18.w,
                child: SvgPicture.asset(AppAssets.iconsPlus),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
