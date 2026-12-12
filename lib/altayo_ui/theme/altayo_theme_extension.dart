import 'package:flutter/material.dart';

import '../foundations/altayo_colors.dart';

@immutable
class AltayoThemeExtension extends ThemeExtension<AltayoThemeExtension> {
  const AltayoThemeExtension({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.onInfoContainer,
    required this.surfaceMuted,
    required this.borderMuted,
    required this.skeletonBase,
    required this.skeletonHighlight,
  });

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;
  final Color surfaceMuted;
  final Color borderMuted;
  final Color skeletonBase;
  final Color skeletonHighlight;

  static const light = AltayoThemeExtension(
    success: AltayoColors.successLight,
    onSuccess: AltayoColors.onColor,
    successContainer: AltayoColors.successContainerLight,
    onSuccessContainer: AltayoColors.onSuccessContainerLight,
    warning: AltayoColors.warningLight,
    onWarning: AltayoColors.onColor,
    warningContainer: AltayoColors.warningContainerLight,
    onWarningContainer: AltayoColors.onWarningContainerLight,
    info: AltayoColors.infoLight,
    onInfo: AltayoColors.onColor,
    infoContainer: AltayoColors.infoContainerLight,
    onInfoContainer: AltayoColors.onInfoContainerLight,
    surfaceMuted: AltayoColors.surfaceMutedLight,
    borderMuted: AltayoColors.borderLight,
    skeletonBase: AltayoColors.skeletonBaseLight,
    skeletonHighlight: AltayoColors.skeletonHighlightLight,
  );

  static const dark = AltayoThemeExtension(
    success: AltayoColors.successDark,
    onSuccess: AltayoColors.onSuccessDark,
    successContainer: AltayoColors.successContainerDark,
    onSuccessContainer: AltayoColors.onSuccessContainerDark,
    warning: AltayoColors.warningDark,
    onWarning: AltayoColors.onWarningDark,
    warningContainer: AltayoColors.warningContainerDark,
    onWarningContainer: AltayoColors.onWarningContainerDark,
    info: AltayoColors.infoDark,
    onInfo: AltayoColors.onInfoDark,
    infoContainer: AltayoColors.infoContainerDark,
    onInfoContainer: AltayoColors.onInfoContainerDark,
    surfaceMuted: AltayoColors.surfaceMutedDark,
    borderMuted: AltayoColors.borderDark,
    skeletonBase: AltayoColors.skeletonBaseDark,
    skeletonHighlight: AltayoColors.skeletonHighlightDark,
  );

  @override
  AltayoThemeExtension copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? surfaceMuted,
    Color? borderMuted,
    Color? skeletonBase,
    Color? skeletonHighlight,
  }) {
    return AltayoThemeExtension(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      borderMuted: borderMuted ?? this.borderMuted,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
    );
  }

  @override
  AltayoThemeExtension lerp(
    ThemeExtension<AltayoThemeExtension>? other,
    double t,
  ) {
    if (other is! AltayoThemeExtension) {
      return this;
    }

    return AltayoThemeExtension(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarningContainer: Color.lerp(
        onWarningContainer,
        other.onWarningContainer,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      onInfo: Color.lerp(onInfo, other.onInfo, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      borderMuted: Color.lerp(borderMuted, other.borderMuted, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
    );
  }
}
