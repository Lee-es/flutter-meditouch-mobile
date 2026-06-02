import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditouch/core/base/base_consumer_screen.dart';
import 'package:meditouch/core/theme/app_theme.dart';
import 'package:meditouch/providers/splash_notifier.dart';

class SplashScreen extends BaseConsumerScreen {
  const SplashScreen({super.key});

  @override
  BaseConsumerScreenState<BaseConsumerScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends BaseConsumerScreenState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _circleScaleAnimation;
  late Animation<double> _logoOpacityAnimation;

  @override
  void onInit() {
    super.onInit();

    debugPrint('[SplashScreen] onInit 호출');
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _circleScaleAnimation = Tween<double>(begin: 0.0, end: 30.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
      ),
    );

    _logoOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    final isSplashCompleted = ref.read(splashProvider);
    debugPrint('[SplashScreen] isSplashCompleted = $isSplashCompleted');
    if (isSplashCompleted) {
      // 이미 애니메이션 끝난 상태면, 바로 완료 상태로 고정
      _controller.value = 1.0;
    } else {
      // 첫 실행일 때만 애니메이션 재생
      _controller.forward().whenComplete(() {
        // 애니메이션이 완전히 끝난 후, Notifier에게 신호를 보냄
        debugPrint('[SplashScreen] 애니메이션 완료 → onAnimationFinish 호출');
        ref.read(splashProvider.notifier).onAnimationFinish();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.backgroundBlue,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: ScaleTransition(
              scale: _circleScaleAnimation,
              child: Container(
                width: 50, // 초기 원 크기
                height: 50,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.backgroundBlue,
                ),
              ),
            ),
          ),

          Center(
            child: FadeTransition(
              opacity: _logoOpacityAnimation,
              child: SvgPicture.asset(AppAssets.iconsLogo),
            ),
          ),
        ],
      ),
    );
  }
}
