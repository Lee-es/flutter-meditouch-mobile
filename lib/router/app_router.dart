import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meditouch/features/auth/screen/company_screen.dart';
import 'package:meditouch/features/auth/screen/company_withdraw_screen.dart';
import 'package:meditouch/features/auth/screen/login_screen.dart';
import 'package:meditouch/features/auth/screen/logout_screen.dart';
import 'package:meditouch/features/auth/screen/signup_screen.dart';
import 'package:meditouch/features/auth/screen/withdraw_screen.dart';
import 'package:meditouch/features/setting/screen/bp_device_connect_screen.dart';
import 'package:meditouch/features/setting/screen/terms_screen.dart';
import 'package:meditouch/features/home/screen/home_screen.dart';
import 'package:meditouch/features/info/screen/bp_info_screen.dart';
import 'package:meditouch/features/setting/screen/my_page_screen.dart';
import 'package:meditouch/features/splash/screen/splash_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:meditouch/features/setting/screen/profile_screen.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter goRouter(Ref ref) {


  return GoRouter(
    initialLocation: '/splash',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/site',
        builder: (context, state) => const CompanyScreen(),
      ),
      GoRoute(
        path: '/info/bp',
        builder: (context, state) => const BpInfoScreen(),
      ),
      GoRoute(
        path: '/my-page',
        builder: (context, state) => const MypageScreen(),
      ),
      GoRoute(
        path: '/my-page/terms',
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: '/my-page/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/my-page/device/bp',
        builder: (context, state) => const BpDeviceConnectScreen(),
      ),
      GoRoute(
        path: '/site-withdraw',
        builder: (context, state) => const CompanyWithdrawScreen(),
      ),
      GoRoute(
        path: '/logout',
        builder: (context, state) => const LogoutScreen(),
      ),
      GoRoute(
        path: '/withdraw',
        builder: (context, state) => const WithdrawScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) {
          // 반드시 extra 로만 진입한다고 가정하는 구조라면 이 정도는 해두는 게 안전
          final extra = state.extra;
          if (extra is! Map<String, dynamic>) {
            // 방어 코드: 잘못 들어온 경우 로그인으로 돌려보내기
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go('/login');
            });
            return const SizedBox.shrink();
          }

          final provider = extra['provider'] as int;
          final providerSub = extra['providerSub'] as String;

          return SignUpScreen(
            provider: provider,
            providerSub: providerSub,
          );
        },
      ),
    ],

  );
}