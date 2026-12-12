import 'package:flutter/material.dart';

import '../theme/altayo_theme_extension.dart';

extension AltayoContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textStyles => theme.textTheme;

  AltayoThemeExtension get altayo {
    return theme.extension<AltayoThemeExtension>() ??
        (theme.brightness == Brightness.dark
            ? AltayoThemeExtension.dark
            : AltayoThemeExtension.light);
  }
}
