import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoActionTone { primary, secondary, success, warning, error, info }

class AltayoActionGridItem {
  const AltayoActionGridItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.tone = AltayoActionTone.primary,
    this.semanticLabel,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final AltayoActionTone tone;
  final VoidCallback onTap;
  final String? semanticLabel;
}

class AltayoActionGrid extends StatelessWidget {
  const AltayoActionGrid({
    super.key,
    required this.items,
    this.minItemWidth = 144,
  });

  final List<AltayoActionGridItem> items;
  final double minItemWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / minItemWidth)
            .floor()
            .clamp(2, 4);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: AltayoSpacing.x1_5,
            mainAxisSpacing: AltayoSpacing.x1_5,
            childAspectRatio: 1.28,
          ),
          itemBuilder: (context, index) {
            return _AltayoActionTile(item: items[index]);
          },
        );
      },
    );
  }
}

class _AltayoActionTile extends StatelessWidget {
  const _AltayoActionTile({required this.item});

  final AltayoActionGridItem item;

  @override
  Widget build(BuildContext context) {
    final palette = _ActionPalette.from(context, item.tone);

    return Semantics(
      button: true,
      label: item.semanticLabel ?? item.title,
      child: Material(
        color: AltayoColors.transparent,
        borderRadius: AltayoRadius.control,
        child: InkWell(
          onTap: item.onTap,
          borderRadius: AltayoRadius.control,
          child: AnimatedContainer(
            duration: AltayoMotion.fast,
            curve: AltayoMotion.standard,
            padding: AltayoSpacing.compactPadding,
            decoration: BoxDecoration(
              color: palette.container,
              borderRadius: AltayoRadius.control,
              border: Border.all(color: palette.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: palette.color,
                    borderRadius: AltayoRadius.circular(AltayoRadius.sm),
                  ),
                  child: SizedBox.square(
                    dimension: AltayoSpacing.x5,
                    child: Icon(
                      item.icon,
                      color: palette.onColor,
                      size: AltayoSpacing.x2_5,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  item.title,
                  style: context.textStyles.titleSmall?.copyWith(
                    color: palette.color,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.subtitle != null) ...[
                  const SizedBox(height: AltayoSpacing.x0_5),
                  Text(
                    item.subtitle!,
                    style: context.textStyles.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionPalette {
  const _ActionPalette({
    required this.color,
    required this.onColor,
    required this.container,
    required this.border,
  });

  final Color color;
  final Color onColor;
  final Color container;
  final Color border;

  static _ActionPalette from(BuildContext context, AltayoActionTone tone) {
    final colors = context.colors;
    final altayo = context.altayo;
    final color = switch (tone) {
      AltayoActionTone.primary => colors.primary,
      AltayoActionTone.secondary => colors.secondary,
      AltayoActionTone.success => altayo.success,
      AltayoActionTone.warning => altayo.warning,
      AltayoActionTone.error => colors.error,
      AltayoActionTone.info => altayo.info,
    };
    final container = switch (tone) {
      AltayoActionTone.primary => colors.primaryContainer,
      AltayoActionTone.secondary => colors.secondaryContainer,
      AltayoActionTone.success => altayo.successContainer,
      AltayoActionTone.warning => altayo.warningContainer,
      AltayoActionTone.error => colors.errorContainer,
      AltayoActionTone.info => altayo.infoContainer,
    };

    return _ActionPalette(
      color: color,
      onColor: AltayoColors.onColor,
      container: container.withValues(alpha: 0.42),
      border: color.withValues(alpha: 0.22),
    );
  }
}
