import 'dart:math';
import 'package:flutter/material.dart';

class ShakeAnimation extends StatefulWidget {
  const ShakeAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 400),
    this.shakeOffset = 8.0, // 좌우로 흔들릴 거리
  });

  final Widget child;
  final Duration duration;
  final double shakeOffset;

  @override
  ShakeAnimationState createState() => ShakeAnimationState();
}

class ShakeAnimationState extends State<ShakeAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// 밖에서 호출해서 흔들기
  void shake() {
    if (_controller.isAnimating) {
      _controller.stop();
    }
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value; // 0 ~ 1
        final shake = sin(t * pi * 6); // 왕복 횟수 조절 (6 = 3번 왕복 느낌)
        final dx = shake * widget.shakeOffset; // 좌우 이동 거리

        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}
