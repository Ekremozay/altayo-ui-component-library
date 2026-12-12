import 'package:flutter/widgets.dart';

class AltayoSpacing {
  const AltayoSpacing._();

  static const none = 0.0;
  static const x0_5 = 4.0;
  static const x1 = 8.0;
  static const x1_5 = 12.0;
  static const x2 = 16.0;
  static const x2_5 = 20.0;
  static const x3 = 24.0;
  static const x4 = 32.0;
  static const x5 = 40.0;
  static const x6 = 48.0;
  static const x7 = 56.0;
  static const x8 = 64.0;
  static const x10 = 80.0;

  static const xs = x0_5;
  static const sm = x1;
  static const md = x2;
  static const lg = x3;
  static const xl = x4;
  static const xxl = x6;

  static const dialogMaxWidth = 420.0;
  static const catalogMaxWidth = 1280.0;
  static const avatarSm = x4;
  static const avatarMd = x5;
  static const avatarLg = x7;
  static const badgeMinSize = x2;
  static const switchWidth = x6;
  static const switchHeight = x3;
  static const stepIconSize = x3;

  static const strokeThin = 2.0;
  static const strokeMedium = 2.5;
  static const strokeThick = 3.0;

  static const screenPadding = EdgeInsets.symmetric(horizontal: x2);
  static const cardPadding = EdgeInsets.all(x2);
  static const compactPadding = EdgeInsets.all(x1_5);
  static const buttonGap = x1;
  static const tileGap = x1_5;

  static EdgeInsets symmetric({
    double horizontal = none,
    double vertical = none,
  }) {
    return EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);
  }
}
