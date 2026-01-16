import "package:flutter/material.dart";

class CustomColor {
  static Color white() {
    return Color(0xfff1f2f2);
  }

  static Color black() {
    return Color(0xff141818);
  }

  static Color darkRed() {
    return Color(0xff8b0000);
  }

  static Color yellow() {
    return Color(0xffecb612);
  }

  static Color yellow10() {
    return yellow().withValues(alpha: 0.1);
  }
}
