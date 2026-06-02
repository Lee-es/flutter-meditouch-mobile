import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditouch/core/theme/app_theme.dart';

/// 공용 mta 디폴트 AppBar
class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DefaultAppBar({
    super.key,
    this.titleText,
    this.onBack,
    this.showBackButton = true,
  }) : assert(
         showBackButton == false || onBack != null,
         'showBackButton=true 이면 onBack 콜백이 필요합니다.',
       );

  final String? titleText;
  final VoidCallback? onBack;
  final bool showBackButton;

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
          color: AppColors.backgroundWhite,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 왼쪽 백 버튼 (옵션)
              if (showBackButton)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: InkWell(
                      onTap: onBack,
                      borderRadius: BorderRadius.circular(24),
                      child: SizedBox(
                        width: 50,
                        height: 24,
                        child: SvgPicture.asset(
                          'assets/icons/back.svg',
                          colorFilter: const ColorFilter.mode(
                            Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // 중앙 타이틀 (항상 Center)
              if (titleText != null && titleText!.isNotEmpty)
                Center(
                  child: Text(
                    titleText!,
                    style: AppTextStyles.titleBlack,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
