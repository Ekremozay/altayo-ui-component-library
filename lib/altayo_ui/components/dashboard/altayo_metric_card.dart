import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';
import '../cards/altayo_card.dart';

enum AltayoMetricTone { primary, success, warning, error, info, neutral }

class AltayoMetricCard extends StatelessWidget {
  const AltayoMetricCard({
    super.key,
    required this.label,
    required this.value,
    this.caption,
    this.icon,
    this.tone = AltayoMetricTone.primary,
    this.onTap,
  });

  final String label;
  final String value;
  final String? caption;
  final IconData? icon;
  final AltayoMetricTone tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = _colorForTone(context);

    return AltayoCard(
      onTap: onTap,
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, color: color, size: AltayoSpacing.x4),
            const SizedBox(width: AltayoSpacing.x1_5),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AltayoSpacing.x0_5),
                Text(
                  value,
                  style: context.textStyles.headlineSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (caption != null) ...[
                  const SizedBox(height: AltayoSpacing.x0_5),
                  Text(caption!, style: context.textStyles.bodySmall),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _colorForTone(BuildContext context) {
    return switch (tone) {
      AltayoMetricTone.primary => context.colors.primary,
      AltayoMetricTone.success => context.altayo.success,
      AltayoMetricTone.warning => context.altayo.warning,
      AltayoMetricTone.error => context.colors.error,
      AltayoMetricTone.info => context.altayo.info,
      AltayoMetricTone.neutral => context.colors.onSurfaceVariant,
    };
  }
}
