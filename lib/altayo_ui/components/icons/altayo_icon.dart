import 'package:flutter/widgets.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoIconTone { primary, neutral, success, warning, error, info, inverse }

class AltayoIcon extends StatelessWidget {
  const AltayoIcon(
    this.icon, {
    super.key,
    this.tone = AltayoIconTone.neutral,
    this.size = AltayoSpacing.x3,
    this.semanticLabel,
  });

  final IconData icon;
  final AltayoIconTone tone;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      AltayoIconTone.primary => context.colors.primary,
      AltayoIconTone.neutral => context.colors.onSurfaceVariant,
      AltayoIconTone.success => context.altayo.success,
      AltayoIconTone.warning => context.altayo.warning,
      AltayoIconTone.error => context.colors.error,
      AltayoIconTone.info => context.altayo.info,
      AltayoIconTone.inverse => context.colors.onPrimary,
    };

    return Icon(icon, color: color, size: size, semanticLabel: semanticLabel);
  }
}
