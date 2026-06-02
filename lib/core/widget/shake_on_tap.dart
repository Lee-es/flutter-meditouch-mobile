import 'dart:math';
import 'package:flutter/material.dart';

class ShakeOnTap extends StatefulWidget {
  const ShakeOnTap({
    super.key,
    required this.child,
    this.onTap,
    this.duration = const Duration(milliseconds: 400),
    this.shakeOffset = 8.0, // 좌우로 흔들릴 거리
  });

  final Widget child;
  final VoidCallback? onTap;
  final Duration duration;
  final double shakeOffset;

  @override
  State<ShakeOnTap> createState() => _ShakeOnTapState();
}

class _ShakeOnTapState extends State<ShakeOnTap>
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

  void _handleTap() {
    if (_controller.isAnimating) {
      _controller.stop();
    }
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;

          final shake = sin(t * pi * 6);
          final dx = shake * widget.shakeOffset;

          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: widget.child,
      ),
    );
  }
}
