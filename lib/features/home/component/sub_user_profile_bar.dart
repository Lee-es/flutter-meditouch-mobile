import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_colors.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/make_box_icon.dart';

class SubUserProfileBar extends StatelessWidget {

  const SubUserProfileBar({
    super.key,
    required this.userName,
    this.siteName,
    this.siteUrl,
  });

  final String userName;
  final String? siteName;
  final String? siteUrl;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54.h,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 왼쪽: 프로필 + 이름
          ConstrainedBox(
            constraints: BoxConstraints( minHeight: 54.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                 Flexible(
                  child: Text(
                    userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                      letterSpacing: 0.25,
                    ),
                  ),
                ),
                if (siteName != null && siteName!.isNotEmpty) ...[
                  SizedBox(width: 5.w),
                  makeNetworkBoxIcon(
                    width: 50,
                    height: 40,
                    circular: 8,
                    color: AppColors.backgroundBlue,
                    imageUrl: siteUrl!,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    siteName!,
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      letterSpacing: 0.25,
                    ),
                  ),
                ],
                SizedBox(width: 9.w),
              ],
            ),
          ),

          // 가운데 여백을 반응형으로
          const Spacer(),

          // // 오른쪽: 두 개의 아이콘 버튼
          // _Icon24(asset: 'assets/icons/user-group.svg', onPressed: () {}),
          // SizedBox(width: 8.w),
          // _Icon24(
          //   asset: 'assets/icons/control.svg',
          //   onPressed: () => {},
          // ),
        ],
      ),
    );
  }
}
