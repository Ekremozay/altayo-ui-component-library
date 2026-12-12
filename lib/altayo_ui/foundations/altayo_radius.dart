import 'package:flutter/widgets.dart';

class AltayoRadius {
  const AltayoRadius._();

  static const none = 0.0;
  static const xs = 6.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const pill = 999.0;

  static const card = BorderRadius.all(Radius.circular(lg));
  static const control = BorderRadius.all(Radius.circular(14));
  static const sheet = BorderRadius.vertical(top: Radius.circular(xl));
  static const round = BorderRadius.all(Radius.circular(pill));

  static BorderRadius circular(double radius) {
    return BorderRadius.all(Radius.circular(radius));
  }
}
