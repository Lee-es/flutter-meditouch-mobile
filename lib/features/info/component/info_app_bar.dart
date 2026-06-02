import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class InfoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InfoAppBar({
    super.key,
    required this.titleText,
    required this.onBack,
    required this.onOpenList,
  });

  final String titleText;
  final VoidCallback onBack;
  final VoidCallback onOpenList;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.backgroundWhite,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: SafeArea(
        top: true,
        bottom: false,
        child: Container(
          height: preferredSize.height,
          padding:  EdgeInsets.symmetric(horizontal: 24.w),
          color: AppColors.backgroundBlue,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: InkWell(
                  onTap: onBack,
                  borderRadius: BorderRadius.circular(12),
                  child: SvgPicture.asset(AppAssets.iconsBack),
                ),
              ),
              const Spacer(),
              Expanded(
                child: Text(titleText, style: AppTextStyles.titleWhite,textAlign: TextAlign.center,),
              ),
              const Spacer(),
              SizedBox(
                width: 24,
                height: 24,
                child: InkWell(
                  onTap: onOpenList,
                  borderRadius: BorderRadius.circular(12),
                  child: SvgPicture.asset(AppAssets.iconsMenu),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
