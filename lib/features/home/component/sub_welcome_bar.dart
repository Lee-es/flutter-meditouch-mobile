import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/theme/app_theme.dart';

import 'package:meditouch/core/extension/l10n_ext.dart';

class SubWelcomeBanner extends StatelessWidget {
  const SubWelcomeBanner({super.key,
    required this.isSite
  });

  final bool isSite;
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;



    final String buttonText = isSite
        ? l10n.btnCompanyQuit       // 예: "기업 관리"
        : l10n.btnCompanyJoin;        // 기존: "기업 연동"

    // 원하는 화면에 맞게 경로 정해줘
    final String targetRoute = isSite
        ? '/site-withdraw'
        : '/site';

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 14, horizontal: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              l10n.homeWelcomeMessage,
              softWrap: true,
              style: AppTextStyles.size16White,
            ),
          ),

          InkWell(
            onTap: () => context.go(targetRoute),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 24.w,
                  height: 24.w,
                  child: SvgPicture.asset(AppAssets.iconsOffice),
                ),
                Text(buttonText, style: AppTextStyles.sizeTenWhite),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
