import 'package:flutter/material.dart';

import '../foundations/altayo_colors.dart';
import '../foundations/altayo_radius.dart';
import '../foundations/altayo_spacing.dart';
import '../foundations/altayo_typography.dart';
import 'altayo_theme_extension.dart';

class AltayoTheme {
  const AltayoTheme._();

  static ThemeData light({
    String fontFamily = AltayoTypography.defaultFontFamily,
  }) {
    return _build(
      colorScheme: AltayoColors.lightScheme(),
      extension: AltayoThemeExtension.light,
      fontFamily: fontFamily,
    );
  }

  static ThemeData dark({
    String fontFamily = AltayoTypography.defaultFontFamily,
  }) {
    return _build(
      colorScheme: AltayoColors.darkScheme(),
      extension: AltayoThemeExtension.dark,
      fontFamily: fontFamily,
    );
  }

  static ThemeData _build({
    required ColorScheme colorScheme,
    required AltayoThemeExtension extension,
    required String fontFamily,
  }) {
    final textTheme = AltayoTypography.textTheme(
      primary: colorScheme.onSurface,
      secondary: colorScheme.onSurfaceVariant,
    );

    final outlineBorder = OutlineInputBorder(
      borderRadius: AltayoRadius.control,
      borderSide: BorderSide(color: colorScheme.outline),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.brightness == Brightness.light
          ? AltayoColors.backgroundLight
          : AltayoColors.backgroundDark,
      textTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[extension],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: AltayoColors.transparent,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 2,
        shadowColor: colorScheme.shadow,
        margin: EdgeInsets.zero,
        surfaceTintColor: AltayoColors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AltayoRadius.card,
          side: BorderSide(color: colorScheme.outlineVariant, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: AltayoSpacing.symmetric(
          horizontal: AltayoSpacing.x2,
          vertical: AltayoSpacing.x2,
        ),
        border: outlineBorder,
        enabledBorder: outlineBorder,
        focusedBorder: outlineBorder.copyWith(
          borderSide: BorderSide(
            color: colorScheme.primary,
            width: AltayoSpacing.strokeThin,
          ),
        ),
        errorBorder: outlineBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: outlineBorder.copyWith(
          borderSide: BorderSide(
            color: colorScheme.error,
            width: AltayoSpacing.strokeThin,
          ),
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        errorStyle: textTheme.bodySmall?.copyWith(color: colorScheme.error),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: textTheme.labelSmall,
        unselectedLabelStyle: textTheme.labelSmall,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surface,
        selectedColor: colorScheme.primaryContainer,
        disabledColor: extension.surfaceMuted,
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onPrimaryContainer,
        ),
        checkmarkColor: colorScheme.onPrimaryContainer,
        side: BorderSide(color: colorScheme.outline),
        shape: const StadiumBorder(),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.disabled)) {
            return colorScheme.outline;
          }
          if (states.contains(WidgetState.selected)) {
            return colorScheme.onPrimary;
          }
          return colorScheme.surface;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.outlineVariant;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return AltayoColors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(colorScheme.onPrimary),
        side: BorderSide(color: colorScheme.outline),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AltayoRadius.xs)),
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.onSurfaceVariant;
        }),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colorScheme.primary,
        unselectedLabelColor: colorScheme.onSurfaceVariant,
        labelStyle: textTheme.labelMedium,
        unselectedLabelStyle: textTheme.labelMedium,
        indicatorColor: colorScheme.primary,
        dividerColor: AltayoColors.transparent,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: AltayoColors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: AltayoRadius.card),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
    );
  }
}
