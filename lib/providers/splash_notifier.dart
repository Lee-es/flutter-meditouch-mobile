import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';


part 'splash_notifier.g.dart'; // 터미널에서 dart run build_runner build 실행 시 생성됨

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  bool build() => false; // 초기에는 항상 "아직 안 끝남"

  void onAnimationFinish() {
    debugPrint('[SplashNotifier] onAnimationFinish(), prev=$state');
    if (!state) {
      state = true;
      debugPrint('[SplashNotifier] state=true 로 변경');
    }
  }
}
