import 'package:flutter/widgets.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoIconMarkTone { primary, secondary, success, warning, error, info }

enum AltayoIconMarkSize { small, medium, large }

class AltayoIconMark extends StatelessWidget {
  const AltayoIconMark({
    super.key,
    required this.icon,
    this.tone = AltayoIconMarkTone.primary,
    this.size = AltayoIconMarkSize.medium,
    this.semanticLabel,
  });

  final IconData icon;
  final AltayoIconMarkTone tone;
  final AltayoIconMarkSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final dimension = switch (size) {
      AltayoIconMarkSize.small => AltayoSpacing.x5,
      AltayoIconMarkSize.medium => AltayoSpacing.x6,
      AltayoIconMarkSize.large => AltayoSpacing.x7,
    };
    final iconSize = switch (size) {
      AltayoIconMarkSize.small => AltayoSpacing.x2_5,
      AltayoIconMarkSize.medium => AltayoSpacing.x3,
      AltayoIconMarkSize.large => AltayoSpacing.x4,
    };
    final palette = _IconMarkPalette.from(context, tone);

    return Semantics(
      image: semanticLabel != null,
      label: semanticLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: AltayoRadius.control,
        ),
        child: SizedBox.square(
          dimension: dimension,
          child: Icon(icon, color: palette.foreground, size: iconSize),
        ),
      ),
    );
  }
}

class _IconMarkPalette {
  const _IconMarkPalette({required this.background, required this.foreground});

  final Color background;
  final Color foreground;

  static _IconMarkPalette from(BuildContext context, AltayoIconMarkTone tone) {
    return switch (tone) {
      AltayoIconMarkTone.primary => _IconMarkPalette(
        background: context.colors.primary,
        foreground: context.colors.onPrimary,
      ),
      AltayoIconMarkTone.secondary => _IconMarkPalette(
        background: context.colors.secondary,
        foreground: context.colors.onSecondary,
      ),
      AltayoIconMarkTone.success => _IconMarkPalette(
        background: context.altayo.success,
        foreground: context.altayo.onSuccess,
      ),
      AltayoIconMarkTone.warning => _IconMarkPalette(
        background: context.altayo.warning,
        foreground: context.altayo.onWarning,
      ),
      AltayoIconMarkTone.error => _IconMarkPalette(
        background: context.colors.error,
        foreground: context.colors.onError,
      ),
      AltayoIconMarkTone.info => _IconMarkPalette(
        background: context.altayo.info,
        foreground: context.altayo.onInfo,
      ),
    };
  }
}
