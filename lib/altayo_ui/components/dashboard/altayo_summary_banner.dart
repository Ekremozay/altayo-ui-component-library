import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_elevation.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoSummaryTone { primary, secondary, success, warning, error, info }

class AltayoSummaryBanner extends StatelessWidget {
  const AltayoSummaryBanner({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.badgeLabel,
    this.leading,
    this.trailingIcon,
    this.tone = AltayoSummaryTone.primary,
  });

  final String title;
  final String value;
  final String? subtitle;
  final String? badgeLabel;
  final Widget? leading;
  final IconData? trailingIcon;
  final AltayoSummaryTone tone;

  @override
  Widget build(BuildContext context) {
    final palette = _SummaryPalette.from(context, tone);

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [palette.color, palette.color.withValues(alpha: 0.78)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AltayoRadius.card,
        boxShadow: AltayoElevation.shadow(
          context.colors.shadow.withValues(alpha: 0.16),
          elevation: AltayoElevation.level2,
        ),
      ),
      child: Padding(
        padding: AltayoSpacing.cardPadding,
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: AltayoSpacing.x2),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: context.textStyles.bodySmall?.copyWith(
                      color: palette.onColor.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: AltayoSpacing.x0_5),
                  Text(
                    value,
                    style: context.textStyles.headlineSmall?.copyWith(
                      color: palette.onColor,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: AltayoSpacing.x1),
                    Text(
                      subtitle!,
                      style: context.textStyles.bodySmall?.copyWith(
                        color: palette.onColor.withValues(alpha: 0.82),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (badgeLabel != null) ...[
                    const SizedBox(height: AltayoSpacing.x1),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: palette.onColor.withValues(alpha: 0.18),
                        borderRadius: AltayoRadius.round,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AltayoSpacing.x1_5,
                          vertical: AltayoSpacing.x0_5,
                        ),
                        child: Text(
                          badgeLabel!,
                          style: context.textStyles.labelMedium?.copyWith(
                            color: palette.onColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailingIcon != null) ...[
              const SizedBox(width: AltayoSpacing.x2),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: palette.onColor.withValues(alpha: 0.18),
                  borderRadius: AltayoRadius.control,
                ),
                child: SizedBox.square(
                  dimension: AltayoSpacing.x6,
                  child: Icon(
                    trailingIcon,
                    color: palette.onColor,
                    size: AltayoSpacing.x3,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryPalette {
  const _SummaryPalette({required this.color, required this.onColor});

  final Color color;
  final Color onColor;

  static _SummaryPalette from(BuildContext context, AltayoSummaryTone tone) {
    return switch (tone) {
      AltayoSummaryTone.primary => _SummaryPalette(
        color: context.colors.primary,
        onColor: context.colors.onPrimary,
      ),
      AltayoSummaryTone.secondary => _SummaryPalette(
        color: context.colors.secondary,
        onColor: context.colors.onSecondary,
      ),
      AltayoSummaryTone.success => _SummaryPalette(
        color: context.altayo.success,
        onColor: context.altayo.onSuccess,
      ),
      AltayoSummaryTone.warning => _SummaryPalette(
        color: context.altayo.warning,
        onColor: context.altayo.onWarning,
      ),
      AltayoSummaryTone.error => _SummaryPalette(
        color: context.colors.error,
        onColor: context.colors.onError,
      ),
      AltayoSummaryTone.info => _SummaryPalette(
        color: context.altayo.info,
        onColor: context.altayo.onInfo,
      ),
    };
  }
}
