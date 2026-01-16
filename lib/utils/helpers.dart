import "dart:math";

import "package:flutter/material.dart";
import "package:project1/utils/breakpoints.dart";

class Helpers {
  final BuildContext context;

  Helpers(this.context);

  static const double KG_TO_LBS = 2.20462;
  static const double LBS_TO_KG = 0.453592;

  Size get screenSize => MediaQuery.of(context).size;

  double get screenWidth => screenSize.width;

  double get screenHeight => screenSize.height;

  double scaleByHeight(double mobileScaler, double tabletScaler) {
    if (screenWidth > 800) {
      return screenHeight * min(tabletScaler, 1);
    } else if (screenWidth <= Breakpoints.mobile) {
      return screenHeight * min(mobileScaler, 1);
    } else {
      return screenHeight * min(tabletScaler, 1);
    }
  }

  double scaleByWidth(double mobileScaler, double tabletScaler) {
    if (screenWidth > 800) {
      return 800 * min(tabletScaler, 1);
    } else if (screenWidth <= Breakpoints.mobile) {
      return screenWidth * min(mobileScaler, 1);
    } else {
      return screenWidth * min(tabletScaler, 1);
    }
  }

  static String convertKgToLbs(String weightInKg) {
    final double kg = double.parse(weightInKg);
    final int lbs = (kg * KG_TO_LBS).round();
    return lbs.toString();
  }

  static String convertLbsToKg(String weightInLbs) {
    final double lbs = double.parse(weightInLbs);
    final int kg = (lbs * LBS_TO_KG).round();
    return kg.toString();
  }
}
