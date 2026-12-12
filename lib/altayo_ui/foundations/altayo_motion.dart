import 'package:flutter/animation.dart';

class AltayoMotion {
  const AltayoMotion._();

  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 220);
  static const slow = Duration(milliseconds: 320);
  static const shimmer = Duration(milliseconds: 1200);

  static const standard = Curves.easeInOut;
  static const entrance = Curves.easeOutCubic;
  static const emphasized = Curves.easeOutBack;

  static const shimmerStops = <double>[0.0, 0.5, 1.0];
  static const shimmerTravelMultiplier = 2.0;
  static const shimmerTravelOffset = 1.0;
}
