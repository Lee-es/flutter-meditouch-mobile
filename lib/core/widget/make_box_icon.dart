import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

Widget makeBoxIcon({
  required final double width,
  required final double height,
  required final double circular,
  required final Color color,
  required final String iconPath,
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(circular),
    ),
    child: Center(child: SvgPicture.asset(iconPath)),
  );
}
Widget makeNetworkBoxIcon({
  required double width,
  required double height,
  required double circular,
  required Color color,
  required String imageUrl,
  BoxFit fit = BoxFit.cover,
  Widget? placeholder,
  Widget? errorWidget,
}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(circular),
    ),
    clipBehavior: Clip.antiAlias,
    child: Padding(
      padding: const EdgeInsets.all(2),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: fit,
        placeholder: (context, url) => placeholder ?? const Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        errorWidget: (context, url, error) => errorWidget ?? const Center(
          child: Icon(Icons.broken_image, size: 20),
        ),
      ),
    ),
  );
}