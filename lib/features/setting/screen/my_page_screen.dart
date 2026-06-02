import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/core/widget/default_app_bar.dart';

import 'package:meditouch/core/widget/bottom_bar.dart';
import 'package:meditouch/core/widget/make_box_icon.dart';
import 'package:meditouch/providers/user_notifier.dart';

class MypageScreen extends BaseConsumerScreen {
  const MypageScreen({super.key});
  @override
  BaseConsumerScreenState<MypageScreen> createState() => _MypageScreenState();
}

class _MypageScreenState extends BaseConsumerScreenState<MypageScreen> {
  @override
  void onInit() {}

  @override
  void onReady() {}

  @override
  void onDispose() {}

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context) {
    // TODO: implement buildAppBar
    // return DefaultAppBar(titleText: '마이페이지', onBack: () => context.go('/home'));
    return const DefaultAppBar(titleText: '마이페이지', showBackButton: false);
  }

  @override
  Widget? buildBottomNavigationBar(BuildContext context) {
    return const BottomBar(location: 'my-page');
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userProvider);

    String userName = '홍길동';
    String? siteName;
    String? siteUrl;



    userData.when(
      data: (data){
        userName = data.user?.userName ?? '홍길동';
        if (data.isSite) {
          siteName = data.site?.siteName;
          siteUrl = data.site?.siteLogoUrl;
        }
      },
      loading: (){},
      error: (_,_){},
    );
    return Column(
      children: [
        // 스크롤 영역
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              // 프로필 카드
              _ProfileCard(name: userName,siteName: siteName,siteUrl: siteUrl,),

              SizedBox(height: 16.h),
              // 개인 설정
              _SettingsSectionCard(
                title: '개인 설정',
                items: [
                  _SettingsItem(
                    label: '개인정보 설정',
                    onTap: () {
                      context.go('/my-page/profile');
                    },
                  ),
                ],
              ),
              SizedBox(height: 16.h),

              // 디바이스 설정
              _SettingsSectionCard(
                title: '디바이스 설정',
                items: [
                  _SettingsItem(
                    label: '디바이스 연동',
                    onTap: () {
                      context.go('/my-page/device/bp');
                    },
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              _SettingsSectionCard(
                title: '기타설정',
                items: [
                  _SettingsItem(
                    label: '약관안내',
                    onTap: () {
                      context.go('/my-page/terms');
                    },
                  ),
                  const _SettingsItem(
                    label: '버전',
                    showChevron: false, // > 아이콘 숨김
                    trailing: Text(
                      'v1.0.0',
                      style: TextStyle(fontSize: 14, color: Color(0xFF808080)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {

  const _ProfileCard({required this.name,required this.siteName,required this.siteUrl});
  final String name;
  final String? siteName;
  final String? siteUrl;
  @override
  Widget build(BuildContext context) {
    final cs = Colors.white;

    return SizedBox(
      height: 115,
      child: Card(
        color: cs,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0.5,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Stack(
            children: [
              Row(
                children: [
                  // 이름/로그인 배지
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 이름 + 드롭다운 아이콘
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(name, style: AppTextStyles.settingUserName),
                            SizedBox(width: 4.w),
                            if (siteName != null && siteName!.isNotEmpty) ...[
                              SizedBox(width: 10.w),
                              makeNetworkBoxIcon(
                                width: 40,
                                height: 30,
                                circular: 8,
                                color: AppColors.backgroundBlue,
                                imageUrl: siteUrl!,
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                siteName!,
                                style: const TextStyle(
                                  fontFamily: 'Pretendard',
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                  letterSpacing: 0.25,
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 8.w),
                        // 카카오 로그인 배지
                        Container(
                          height: 24, // 필요하면 24.h 로
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFCED),
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // 컨테이너 높이의 0.8배
                              final iconSize = constraints.maxHeight * 0.8;

                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center, // 세로 중앙 정렬
                                children: [
                                  SizedBox(
                                    width: iconSize,
                                    height: iconSize,
                                    child: SvgPicture.asset(
                                      'assets/icons/kakao.svg',
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  const Text(
                                    '카카오 로그인',
                                    style: AppTextStyles.settingSocial,
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // Align(
              //   alignment: Alignment.centerRight,
              //   child: Padding(
              //     padding: const EdgeInsets.only(right: 8),
              //     child: InkWell(
              //       onTap: (){},
              //         borderRadius: BorderRadius.circular(24),
              //         child: SizedBox(
              //           width: 24,
              //           height: 24,
              //           child: SvgPicture.asset(AppAssets.iconsUserGroup,colorFilter: const ColorFilter.mode(
              //             Colors.black,
              //             BlendMode.srcIn,
              //           )),
              //         )
              //     )
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsItem {
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing; // 오른쪽에 버전 텍스트 등
  final bool showChevron; // > 아이콘 표시 여부

  const _SettingsItem({
    required this.label,
    this.onTap,
    this.trailing,
    this.showChevron = true,
  });
}

class _SettingsSectionCard extends StatelessWidget {
  const _SettingsSectionCard({required this.title, required this.items});

  final String title;
  final List<_SettingsItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 타이틀
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Text(title, style: AppTextStyles.settingTitle),
          ),
          const Divider(height: 1, thickness: 0.5, color: Color(0xFFE5E5E5)),

          // 아이템 리스트
          ...List.generate(items.length, (index) {
            final item = items[index];
            final isLast = index == items.length - 1;

            return Column(
              children: [
                InkWell(
                  onTap: item.onTap,
                  child: SizedBox(
                    height: 60,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          // 왼쪽 타이틀
                          Expanded(
                            child: Text(
                              item.label,
                              style: AppTextStyles.settingLabel,
                            ),
                          ),

                          // 오른쪽 trailing / > 아이콘
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (item.trailing != null) ...[
                                item.trailing!,
                                const SizedBox(width: 8),
                              ],
                              if (item.showChevron)
                                const Icon(Icons.chevron_right_rounded),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (!isLast)
                  const Divider(
                    height: 1,
                    thickness: 0.5,
                    color: Color(0xFFE5E5E5),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
