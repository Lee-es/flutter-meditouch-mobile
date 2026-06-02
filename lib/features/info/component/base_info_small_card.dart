import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class BaseInfoSmallCard extends StatelessWidget {
  const BaseInfoSmallCard({super.key});

  @protected
  Widget buildChildren(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150.w,
      height: 120.h,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        shadows: const [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 4,
            offset: Offset(0, 2),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
        child: buildChildren(context),
      ),
    );
  }
}
