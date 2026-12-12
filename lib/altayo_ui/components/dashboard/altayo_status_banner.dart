import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../badges/altayo_badge.dart';
import '../buttons/altayo_button.dart';
import '../cards/altayo_card.dart';

enum AltayoStatusTone { primary, success, warning, error, info }

class AltayoStatusBanner extends StatelessWidget {
  const AltayoStatusBanner({
    super.key,
    required this.title,
    required this.message,
    this.icon,
    this.tone = AltayoStatusTone.info,
    this.detailLabel,
    this.detailValue,
    this.badgeLabel,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final String title;
  final String message;
  final IconData? icon;
  final AltayoStatusTone tone;
  final String? detailLabel;
  final String? detailValue;
  final String? badgeLabel;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final palette = _StatusPalette.from(context, tone);

    return AltayoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: palette.color,
                  borderRadius: AltayoRadius.control,
                ),
                child: SizedBox.square(
                  dimension: AltayoSpacing.x6,
                  child: Icon(
                    icon ?? Icons.info_outline,
                    color: palette.onColor,
                    size: AltayoSpacing.x2_5,
                  ),
                ),
              ),
              const SizedBox(width: AltayoSpacing.x1_5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: context.textStyles.titleMedium?.copyWith(
                        color: palette.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AltayoSpacing.x0_5),
                    Text(
                      message,
                      style: context.textStyles.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (detailLabel != null || detailValue != null || badgeLabel != null)
            Padding(
              padding: const EdgeInsets.only(top: AltayoSpacing.x2),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: palette.container.withValues(alpha: 0.34),
                  borderRadius: AltayoRadius.control,
                  border: Border.all(
                    color: palette.color.withValues(alpha: 0.2),
                  ),
                ),
                child: Padding(
                  padding: AltayoSpacing.compactPadding,
                  child: Row(
                    children: [
                      if (detailLabel != null || detailValue != null)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (detailLabel != null)
                                Text(
                                  detailLabel!,
                                  style: context.textStyles.bodySmall,
                                ),
                              if (detailValue != null) ...[
                                const SizedBox(height: AltayoSpacing.x0_5),
                                Text(
                                  detailValue!,
                                  style: context.textStyles.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ],
                          ),
                        ),
                      if (badgeLabel != null)
                        AltayoBadge(label: badgeLabel, tone: palette.badgeTone),
                    ],
                  ),
                ),
              ),
            ),
          if (actionLabel != null) ...[
            const SizedBox(height: AltayoSpacing.x2),
            AltayoButton(
              title: actionLabel!,
              onTap: onAction,
              type: AltayoButtonType.primary,
              leading: Icon(actionIcon ?? Icons.refresh),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusPalette {
  const _StatusPalette({
    required this.color,
    required this.onColor,
    required this.container,
    required this.badgeTone,
  });

  final Color color;
  final Color onColor;
  final Color container;
  final AltayoBadgeTone badgeTone;

  static _StatusPalette from(BuildContext context, AltayoStatusTone tone) {
    return switch (tone) {
      AltayoStatusTone.primary => _StatusPalette(
        color: context.colors.primary,
        onColor: context.colors.onPrimary,
        container: context.colors.primaryContainer,
        badgeTone: AltayoBadgeTone.primary,
      ),
      AltayoStatusTone.success => _StatusPalette(
        color: context.altayo.success,
        onColor: context.altayo.onSuccess,
        container: context.altayo.successContainer,
        badgeTone: AltayoBadgeTone.success,
      ),
      AltayoStatusTone.warning => _StatusPalette(
        color: context.altayo.warning,
        onColor: context.altayo.onWarning,
        container: context.altayo.warningContainer,
        badgeTone: AltayoBadgeTone.warning,
      ),
      AltayoStatusTone.error => _StatusPalette(
        color: context.colors.error,
        onColor: context.colors.onError,
        container: context.colors.errorContainer,
        badgeTone: AltayoBadgeTone.error,
      ),
      AltayoStatusTone.info => _StatusPalette(
        color: context.altayo.info,
        onColor: context.altayo.onInfo,
        container: context.altayo.infoContainer,
        badgeTone: AltayoBadgeTone.info,
      ),
    };
  }
}
