import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../badges/altayo_badge.dart';

enum AltayoActivityTone { primary, success, warning, error, info, neutral }

class AltayoActivityTile extends StatelessWidget {
  const AltayoActivityTile({
    super.key,
    required this.title,
    this.subtitle,
    this.meta,
    this.leadingIcon,
    this.leadingTone = AltayoActivityTone.primary,
    this.leadingColor,
    this.trailing,
    this.badgeLabel,
    this.badgeTone = AltayoBadgeTone.neutral,
    this.onTap,
    this.onLongPress,
  });

  final String title;
  final String? subtitle;
  final String? meta;
  final IconData? leadingIcon;
  final AltayoActivityTone leadingTone;
  final Color? leadingColor;
  final Widget? trailing;
  final String? badgeLabel;
  final AltayoBadgeTone badgeTone;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final color = leadingColor ?? _colorForTone(context, leadingTone);

    return Semantics(
      button: onTap != null,
      child: AnimatedContainer(
        duration: AltayoMotion.fast,
        curve: AltayoMotion.standard,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: AltayoRadius.control,
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Material(
          color: AltayoColors.transparent,
          borderRadius: AltayoRadius.control,
          child: InkWell(
            onTap: onTap,
            onLongPress: onLongPress,
            borderRadius: AltayoRadius.control,
            child: Padding(
              padding: AltayoSpacing.compactPadding,
              child: Row(
                children: [
                  if (leadingIcon != null) ...[
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: AltayoRadius.control,
                      ),
                      child: SizedBox.square(
                        dimension: AltayoSpacing.x5,
                        child: Icon(
                          leadingIcon,
                          color: color,
                          size: AltayoSpacing.x2_5,
                        ),
                      ),
                    ),
                    const SizedBox(width: AltayoSpacing.x1_5),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          style: context.textStyles.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: AltayoSpacing.x0_5),
                          Text(
                            subtitle!,
                            style: context.textStyles.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                        if (meta != null) ...[
                          const SizedBox(height: AltayoSpacing.x0_5),
                          Text(
                            meta!,
                            style: context.textStyles.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (badgeLabel != null) ...[
                    const SizedBox(width: AltayoSpacing.x1),
                    AltayoBadge(label: badgeLabel, tone: badgeTone),
                  ],
                  if (trailing != null) ...[
                    const SizedBox(width: AltayoSpacing.x1),
                    trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _colorForTone(BuildContext context, AltayoActivityTone tone) {
    return switch (tone) {
      AltayoActivityTone.primary => context.colors.primary,
      AltayoActivityTone.success => context.altayo.success,
      AltayoActivityTone.warning => context.altayo.warning,
      AltayoActivityTone.error => context.colors.error,
      AltayoActivityTone.info => context.altayo.info,
      AltayoActivityTone.neutral => context.colors.onSurfaceVariant,
    };
  }
}
