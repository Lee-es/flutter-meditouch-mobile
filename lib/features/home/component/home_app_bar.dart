import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditouch/features/home/component/sub_user_profile_bar.dart';
import 'package:meditouch/features/home/component/sub_welcome_bar.dart';

import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/providers/user_notifier.dart';

class HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(136);

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    
    final userData = ref.watch(userProvider);
    
    String userName = '홍길동';
    String? siteName;
    String? siteUrl;
    bool isSite = false;
    
    userData.when(
      data: (data){
        userName = data.user?.userName ?? '홍길동';
        isSite = data.isSite;
        if (data.isSite) {
          siteName = data.site?.siteName;
          siteUrl = data.site?.siteLogoUrl;
        }
      },
      loading: (){},
      error: (_,_){},
    );
    
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.backgroundBlue,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: SafeArea(
        top: true,
        bottom: false,
        child: Container(
          width: double.infinity,
          height: preferredSize.height,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          color: AppColors.backgroundBlue,
          child: Column(children: [SubUserProfileBar(userName: userName,siteName: siteName,siteUrl: siteUrl,), SubWelcomeBanner(isSite: isSite,)]),
        ),
      ),
    );
  }
}
