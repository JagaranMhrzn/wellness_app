import 'package:flutter/material.dart';
import 'package:wellness_app/core/constants/build_context_extension.dart';

import '../../common/model/color_model.dart';

class AppColors {
  AppColors._();

  static ColorModel blackColor = ColorModel(
    darkModeColor: Colors.black,
    lightModeColor: Colors.black,
  );

  static ColorModel whiteColor = ColorModel(
    darkModeColor: Colors.white,
    lightModeColor: Colors.white,
  );

  static ColorModel darkGreyColor = ColorModel(
    darkModeColor: Colors.white.withOpacity(0.2),
    lightModeColor: Colors.white.withOpacity(0.2),
  );
}

Color getColorByTheme({
  required BuildContext context,
  required ColorModel? colorClass,
  Color fallbackLight = Colors.black,
  Color fallbackDark = Colors.white,
}) {
  final isDark = context.isDark;
  if (colorClass == null) {
    return isDark ? fallbackDark : fallbackLight;
  }

  return isDark ? (colorClass.darkModeColor) : (colorClass.lightModeColor);
}
