import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class BottomBar extends StatelessWidget {
  final String location;
  final ValueChanged<String>? onChanged;

  const BottomBar({super.key, required this.location, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: SizedBox(
          height: 50.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(context, id: 'home', asset: 'assets/icons/home.svg'),
              _navItem(
                context,
                id: 'my-page',
                asset: 'assets/icons/my-page.svg',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required String id,
    required String asset,
  }) {
    final bool active = (location == id);

    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () {
        onChanged?.call(id); // 기존 콜백 유지
        if (id == 'home') {
          context.go('/home');
        } else if (id == 'my-page') {
          context.go('/my-page');
        }
      },
      child: Container(
        width: 56,
        height: 56,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.backgroundCloudyWhite,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.backgroundCloudyWhite,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: SvgPicture.asset(
          asset,
          width: 28,
          height: 28,
          colorFilter: ColorFilter.mode(
            active ? AppColors.backgroundBlue : AppColors.backgroundGray,
            BlendMode.srcIn,
          ), // 아이콘 색
        ),
      ),
    );
  }
}
