import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoBadgeTone { primary, success, warning, error, info, neutral }

class AltayoBadge extends StatelessWidget {
  const AltayoBadge({
    super.key,
    this.label,
    this.tone = AltayoBadgeTone.primary,
    this.compact = false,
  });

  final String? label;
  final AltayoBadgeTone tone;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = _BadgePalette.from(context, tone);

    return Semantics(
      label: label == null ? 'Status indicator' : 'Status $label',
      child: Container(
        constraints: const BoxConstraints(
          minWidth: AltayoSpacing.badgeMinSize,
          minHeight: AltayoSpacing.badgeMinSize,
        ),
        padding: label == null
            ? EdgeInsets.zero
            : EdgeInsets.symmetric(
                horizontal: compact ? AltayoSpacing.x0_5 : AltayoSpacing.x1,
                vertical: AltayoSpacing.x0_5,
              ),
        decoration: BoxDecoration(
          color: palette.background,
          borderRadius: AltayoRadius.round,
        ),
        alignment: Alignment.center,
        child: label == null
            ? null
            : Text(
                label!,
                style: context.textStyles.labelSmall?.copyWith(
                  color: palette.foreground,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
      ),
    );
  }
}

class _BadgePalette {
  const _BadgePalette({required this.background, required this.foreground});

  final Color background;
  final Color foreground;

  static _BadgePalette from(BuildContext context, AltayoBadgeTone tone) {
    return switch (tone) {
      AltayoBadgeTone.primary => _BadgePalette(
        background: context.colors.primaryContainer,
        foreground: context.colors.onPrimaryContainer,
      ),
      AltayoBadgeTone.success => _BadgePalette(
        background: context.altayo.successContainer,
        foreground: context.altayo.onSuccessContainer,
      ),
      AltayoBadgeTone.warning => _BadgePalette(
        background: context.altayo.warningContainer,
        foreground: context.altayo.onWarningContainer,
      ),
      AltayoBadgeTone.error => _BadgePalette(
        background: context.colors.errorContainer,
        foreground: context.colors.onErrorContainer,
      ),
      AltayoBadgeTone.info => _BadgePalette(
        background: context.altayo.infoContainer,
        foreground: context.altayo.onInfoContainer,
      ),
      AltayoBadgeTone.neutral => _BadgePalette(
        background: context.altayo.surfaceMuted,
        foreground: context.colors.onSurfaceVariant,
      ),
    };
  }
}
