import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgAssetsWidget extends StatelessWidget {
  final String svgPath;
  final Color? color;
  final double? height;
  final double? width;

  const SvgAssetsWidget({
    super.key,
    required this.svgPath,
    this.color,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      svgPath,
      color: color ?? Colors.white,
      height: height ?? 40,
      width: width ?? 40,
    );
  }
}
