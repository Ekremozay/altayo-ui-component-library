import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AltayoTypography {
  const AltayoTypography._();

  static const defaultFontFamily = 'Outfit';
  static const bodyFontFamily = 'Manrope';

  static TextTheme textTheme({required Color primary, required Color secondary}) {
    TextStyle display(double size, FontWeight weight, Color color) {
      return GoogleFonts.outfit(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.25,
        letterSpacing: -0.2,
      );
    }

    TextStyle body(double size, FontWeight weight, Color color) {
      return GoogleFonts.manrope(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.4,
        letterSpacing: 0,
      );
    }

    return TextTheme(
      displayLarge: display(40, FontWeight.w700, primary),
      displayMedium: display(32, FontWeight.w700, primary),
      displaySmall: display(28, FontWeight.w700, primary),
      headlineLarge: display(24, FontWeight.w700, primary),
      headlineMedium: display(22, FontWeight.w600, primary),
      headlineSmall: display(20, FontWeight.w600, primary),
      titleLarge: display(18, FontWeight.w600, primary),
      titleMedium: display(16, FontWeight.w600, primary),
      titleSmall: display(14, FontWeight.w600, primary),
      bodyLarge: body(16, FontWeight.w400, primary),
      bodyMedium: body(14, FontWeight.w400, primary),
      bodySmall: body(12, FontWeight.w400, secondary),
      labelLarge: body(16, FontWeight.w600, primary),
      labelMedium: body(14, FontWeight.w600, primary),
      labelSmall: body(12, FontWeight.w600, secondary),
    );
  }
}
