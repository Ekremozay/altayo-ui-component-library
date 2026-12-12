import 'package:flutter/material.dart';

class AltayoElevation {
  const AltayoElevation._();

  static const none = 0.0;
  static const level1 = 1.0;
  static const level2 = 3.0;
  static const level3 = 6.0;
  static const level4 = 12.0;

  static List<BoxShadow> shadow(Color color, {double elevation = level1}) {
    if (elevation <= none) {
      return const <BoxShadow>[];
    }

    return <BoxShadow>[
      BoxShadow(
        color: color,
        blurRadius: elevation * 6,
        offset: Offset(0, elevation * 2),
      ),
    ];
  }
}
