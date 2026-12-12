import 'package:flutter/widgets.dart';

class AltayoBreakpoints {
  const AltayoBreakpoints._();

  static const mobile = 600.0;
  static const tablet = 840.0;
  static const desktop = 1200.0;

  static const compact = mobile;
  static const medium = tablet;
  static const expanded = desktop;
}

enum AltayoDeviceClass { mobile, tablet, desktop }

enum AltayoWindowSize { compact, medium, expanded }

class AltayoResponsive {
  const AltayoResponsive._();

  static AltayoDeviceClass deviceOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    if (width >= AltayoBreakpoints.desktop) {
      return AltayoDeviceClass.desktop;
    }

    if (width >= AltayoBreakpoints.tablet) {
      return AltayoDeviceClass.tablet;
    }

    return AltayoDeviceClass.mobile;
  }

  static AltayoWindowSize sizeOf(BuildContext context) {
    return switch (deviceOf(context)) {
      AltayoDeviceClass.mobile => AltayoWindowSize.compact,
      AltayoDeviceClass.tablet => AltayoWindowSize.medium,
      AltayoDeviceClass.desktop => AltayoWindowSize.expanded,
    };
  }

  static T value<T>(
    BuildContext context, {
    required T compact,
    T? tablet,
    T? desktop,
    T? medium,
    T? expanded,
  }) {
    return switch (deviceOf(context)) {
      AltayoDeviceClass.mobile => compact,
      AltayoDeviceClass.tablet => tablet ?? medium ?? compact,
      AltayoDeviceClass.desktop =>
        desktop ?? expanded ?? tablet ?? medium ?? compact,
    };
  }

  static int columns(
    BuildContext context, {
    int mobile = 1,
    int tablet = 2,
    int desktop = 3,
  }) {
    return value(context, compact: mobile, tablet: tablet, desktop: desktop);
  }
}
