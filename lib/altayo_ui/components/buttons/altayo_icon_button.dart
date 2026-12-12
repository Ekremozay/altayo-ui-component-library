import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoIconButtonTone { primary, neutral, danger }

class AltayoIconButton extends StatelessWidget {
  const AltayoIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
    this.tone = AltayoIconButtonTone.neutral,
    this.size = AltayoSpacing.x5,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final String semanticLabel;
  final AltayoIconButtonTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      AltayoIconButtonTone.primary => context.colors.primary,
      AltayoIconButtonTone.neutral => context.colors.onSurface,
      AltayoIconButtonTone.danger => context.colors.error,
    };

    return Semantics(
      button: true,
      label: semanticLabel,
      enabled: onTap != null,
      child: Material(
        color: AltayoColors.transparent,
        borderRadius: AltayoRadius.control,
        child: InkWell(
          onTap: onTap,
          borderRadius: AltayoRadius.control,
          child: SizedBox.square(
            dimension: size,
            child: Icon(
              icon,
              color: onTap == null ? context.colors.onSurfaceVariant : color,
              size: AltayoSpacing.x3,
            ),
          ),
        ),
      ),
    );
  }
}
