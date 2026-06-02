import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meditouch/core/theme/app_theme.dart';

class RangeSegmentBar extends StatelessWidget {
  const RangeSegmentBar({
    super.key,
    required this.colors, // 구간 색상
    this.weights, // 구간 가중치(없으면 균등)
    this.height = 24,
    this.radius = 999,
    this.showBorder = true,
    required this.indicatorSegment, // 1..colors.length (null이면 표시 안 함)
    this.indicatorWidth = 2,
    this.indicatorColor = Colors.black,
    this.trackPadding = const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
    this.shadow = const BoxShadow(
      color: Color(0x26000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  });

  final List<Color> colors;
  final List<double>? weights;

  final double height;
  final double radius;
  final bool showBorder;

  /// 1-based 구간 번호(예: 1,2,3,4,5)
  final int? indicatorSegment;

  final double indicatorWidth;
  final Color indicatorColor;
  final EdgeInsets trackPadding;
  final BoxShadow shadow;

  @override
  Widget build(BuildContext context) {
    assert(colors.isNotEmpty, 'colors는 비어있을 수 없습니다.');
    assert(
      weights == null || weights!.length == colors.length,
      'weights 길이는 colors 길이와 같아야 합니다.',
    );

    // 가중치 확정(없으면 균등 1.0)
    final w = (weights == null || weights!.isEmpty)
        ? List<double>.filled(colors.length, 1.0)
        : weights!;
    final total = w
        .fold<double>(0, (a, b) => a + b)
        .clamp(0.0001, double.infinity);
    final r = BorderRadius.circular(radius);

    return Container(
      width: 110.w,
      height: 20.h,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: AppColors.backgroundWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        shadows: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 2,
            offset: Offset(1, 1),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(boxShadow: [shadow]),
        child: SizedBox(
          height: height,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final trackWidth = constraints.maxWidth - trackPadding.horizontal;

              // 인디케이터 위치(0..1) 계산: 구간 중앙
              double? indicatorFraction;
              if (indicatorSegment != null) {
                final idx = (indicatorSegment! - 1).clamp(0, colors.length - 1);
                double start = 0;
                for (int i = 0; i < idx; i++) {
                  start += w[i];
                }
                final center = start + (w[idx] / 2);
                indicatorFraction = (center / total).clamp(0.0, 1.0);
              }

              // flex = 가중치 비례
              final segments = List.generate(colors.length, (i) {
                final flex = ((w[i] / total) * 1000).round().clamp(1, 1000);
                return Expanded(
                  flex: flex,
                  child: Container(color: colors[i]),
                );
              });

              return Stack(
                children: [
                  // 구간 색상 트랙
                  Positioned(
                    left: trackPadding.left,
                    right: trackPadding.right,
                    top: trackPadding.top,
                    bottom: trackPadding.bottom,
                    child: ClipRRect(
                      borderRadius: r,
                      child: Row(children: segments),
                    ),
                  ),

                  // 테두리
                  if (showBorder)
                    Positioned(
                      left: trackPadding.left,
                      right: trackPadding.right,
                      top: trackPadding.top,
                      bottom: trackPadding.bottom,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius: r,
                            border: Border.all(
                              color: Colors.black.withValues(alpha: 0.08),
                              width: 1,
                            ),
                          ),
                        ),
                      ),
                    ),

                  // 인디케이터(구간 중앙)
                  if (indicatorFraction != null)
                    Positioned(
                      left:
                          trackPadding.left +
                          indicatorFraction * trackWidth -
                          (indicatorWidth / 2),
                      top: 0.0,
                      bottom: 10.0,
                      child: Container(
                        width: indicatorWidth,
                        decoration: BoxDecoration(
                          color: indicatorColor,
                          borderRadius: BorderRadius.circular(radius),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
