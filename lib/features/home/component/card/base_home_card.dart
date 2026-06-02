import 'package:flutter/material.dart';

abstract class BaseHomeCard extends StatelessWidget {
  const BaseHomeCard({
    super.key,
    required this.onPressed,
    this.minWidth,
    this.maxWidth,
    this.minHeight,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.radius = 16.0,
    this.backgroundColor = Colors.white,
    this.elevation = 0.0,
    this.shadow = const BoxShadow(
      color: Color(0x0F000000), // 6% black
      blurRadius: 4,
      offset: Offset(4, 4),
    ),
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.min,
  });

  final VoidCallback onPressed;

  final double? minWidth;
  final double? maxWidth;
  final double? minHeight;

  final EdgeInsetsGeometry padding;
  final double radius;
  final Color backgroundColor;
  final double elevation;
  final BoxShadow shadow;

  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  @protected
  List<Widget> buildChildren(BuildContext context);

  @override
  Widget build(BuildContext context) {
    final constraints = BoxConstraints(
      minWidth: minWidth ?? 0,
      maxWidth: maxWidth ?? double.infinity,
      minHeight: minHeight ?? 0,
    );

    return Semantics(
      button: true,
      child: Material(
        color: backgroundColor,
        elevation: elevation,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(radius),
          child: ConstrainedBox(
            constraints: constraints,
            child: Container(
              padding: padding,
              decoration: ShapeDecoration(
                color: backgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(radius),
                ),
                shadows: [shadow],
              ),
              child: Column(
                crossAxisAlignment: crossAxisAlignment,
                mainAxisSize: mainAxisSize,
                children: buildChildren(context),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
