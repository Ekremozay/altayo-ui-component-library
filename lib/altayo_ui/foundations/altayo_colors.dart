import 'package:flutter/material.dart';

class AltayoColors {
  const AltayoColors._();

  static const onColor = Colors.white;
  static const transparent = Colors.transparent;

  static const primaryLight = Color(0xFFC9974B);
  static const primaryDark = Color(0xFFE0B36C);
  static const secondaryLight = Color(0xFF10B981);
  static const secondaryDark = Color(0xFF34D399);
  static const onPrimaryBrand = Color(0xFF0F172A);
  static const successLight = Color(0xFF16A34A);
  static const successDark = Color(0xFF4ADE80);
  static const warningLight = Color(0xFFF59E0B);
  static const warningDark = Color(0xFFFBBF24);
  static const errorLight = Color(0xFFDC2626);
  static const errorDark = Color(0xFFF87171);
  static const infoLight = Color(0xFF0284C7);
  static const infoDark = Color(0xFF38BDF8);

  static const backgroundLight = Color(0xFFFAFAFA);
  static const backgroundDark = Color(0xFF0F172A);
  static const surfaceLight = Color(0xFFFFFFFF);
  static const surfaceDark = Color(0xFF1E293B);
  static const surfaceMutedLight = Color(0xFFF3F4F6);
  static const surfaceMutedDark = Color(0xFF273449);

  static const textPrimaryLight = Color(0xFF111827);
  static const textPrimaryDark = Color(0xFFF8FAFC);
  static const textSecondaryLight = Color(0xFF6B7280);
  static const textSecondaryDark = Color(0xFF94A3B8);
  static const borderLight = Color(0xFFE5E7EB);
  static const borderDark = Color(0xFF334155);
  static const primaryContainerLight = Color(0xFFFCE9C8);
  static const onPrimaryContainerLight = Color(0xFF7A4A12);
  static const secondaryContainerLight = Color(0xFFECFDF5);
  static const onSecondaryContainerLight = Color(0xFF047857);
  static const warningContainerLight = Color(0xFFFEF3C7);
  static const onWarningContainerLight = Color(0xFF92400E);
  static const errorContainerLight = Color(0xFFFEF2F2);
  static const onErrorContainerLight = Color(0xFFB91C1C);
  static const successContainerLight = Color(0xFFDCFCE7);
  static const onSuccessContainerLight = Color(0xFF166534);
  static const infoContainerLight = Color(0xFFE0F2FE);
  static const onInfoContainerLight = Color(0xFF075985);
  static const skeletonBaseLight = Color(0xFFE5E7EB);
  static const skeletonHighlightLight = Color(0xFFF9FAFB);
  static const shadowLight = Color(0x1F111827);
  static const scrimLight = Color(0x80000000);

  static const primaryContainerDark = Color(0xFF3A2E12);
  static const onPrimaryContainerDark = Color(0xFFFCE9C8);
  static const secondaryContainerDark = Color(0xFF064E3B);
  static const onSecondaryContainerDark = Color(0xFFD1FAE5);
  static const warningContainerDark = Color(0xFF78350F);
  static const onWarningContainerDark = Color(0xFFFEF3C7);
  static const onWarningDark = Color(0xFF451A03);
  static const errorContainerDark = Color(0xFF7F1D1D);
  static const onErrorContainerDark = Color(0xFFFEE2E2);
  static const onErrorDark = Color(0xFF450A0A);
  static const successContainerDark = Color(0xFF14532D);
  static const onSuccessContainerDark = Color(0xFFDCFCE7);
  static const onSuccessDark = Color(0xFF052E16);
  static const infoContainerDark = Color(0xFF075985);
  static const onInfoContainerDark = Color(0xFFE0F2FE);
  static const onInfoDark = Color(0xFF082F49);
  static const skeletonBaseDark = Color(0xFF334155);
  static const skeletonHighlightDark = Color(0xFF475569);
  static const shadowDark = Color(0x66000000);
  static const scrimDark = Color(0xB3000000);

  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: primaryLight,
      onPrimary: onPrimaryBrand,
      primaryContainer: primaryContainerLight,
      onPrimaryContainer: onPrimaryContainerLight,
      secondary: secondaryLight,
      onSecondary: onColor,
      secondaryContainer: secondaryContainerLight,
      onSecondaryContainer: onSecondaryContainerLight,
      tertiary: warningLight,
      onTertiary: onColor,
      tertiaryContainer: warningContainerLight,
      onTertiaryContainer: onWarningContainerLight,
      error: errorLight,
      onError: onColor,
      errorContainer: errorContainerLight,
      onErrorContainer: onErrorContainerLight,
      surface: surfaceLight,
      onSurface: textPrimaryLight,
      onSurfaceVariant: textSecondaryLight,
      outline: borderLight,
      outlineVariant: surfaceMutedLight,
      shadow: shadowLight,
      scrim: scrimLight,
      inverseSurface: surfaceDark,
      onInverseSurface: textPrimaryDark,
      inversePrimary: primaryDark,
    );
  }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: primaryDark,
      onPrimary: backgroundDark,
      primaryContainer: primaryContainerDark,
      onPrimaryContainer: onPrimaryContainerDark,
      secondary: secondaryDark,
      onSecondary: onSuccessDark,
      secondaryContainer: secondaryContainerDark,
      onSecondaryContainer: onSecondaryContainerDark,
      tertiary: warningDark,
      onTertiary: onWarningDark,
      tertiaryContainer: warningContainerDark,
      onTertiaryContainer: onWarningContainerDark,
      error: errorDark,
      onError: onErrorDark,
      errorContainer: errorContainerDark,
      onErrorContainer: onErrorContainerDark,
      surface: surfaceDark,
      onSurface: textPrimaryDark,
      onSurfaceVariant: textSecondaryDark,
      outline: borderDark,
      outlineVariant: surfaceMutedDark,
      shadow: shadowDark,
      scrim: scrimDark,
      inverseSurface: surfaceLight,
      onInverseSurface: textPrimaryLight,
      inversePrimary: primaryLight,
    );
  }
}
