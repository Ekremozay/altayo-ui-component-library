import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_elevation.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../buttons/altayo_button.dart';

enum AltayoCardType { basic, selectable, info, action }

class AltayoCard extends StatelessWidget {
  const AltayoCard({
    super.key,
    this.type = AltayoCardType.basic,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.footer,
    this.selected = false,
    this.enabled = true,
    this.onTap,
    this.actionLabel,
    this.onAction,
    this.padding = AltayoSpacing.cardPadding,
  });

  const AltayoCard.selectable({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.footer,
    this.selected = false,
    this.enabled = true,
    this.onTap,
    this.padding = AltayoSpacing.cardPadding,
  }) : type = AltayoCardType.selectable,
       actionLabel = null,
       onAction = null;

  const AltayoCard.info({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.footer,
    this.enabled = true,
    this.onTap,
    this.padding = AltayoSpacing.cardPadding,
  }) : type = AltayoCardType.info,
       selected = false,
       actionLabel = null,
       onAction = null;

  const AltayoCard.action({
    super.key,
    this.title,
    this.subtitle,
    this.child,
    this.leading,
    this.trailing,
    this.footer,
    this.enabled = true,
    this.onTap,
    required this.actionLabel,
    required this.onAction,
    this.padding = AltayoSpacing.cardPadding,
  }) : type = AltayoCardType.action,
       selected = false;

  final AltayoCardType type;
  final String? title;
  final String? subtitle;
  final Widget? child;
  final Widget? leading;
  final Widget? trailing;
  final Widget? footer;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final altayo = context.altayo;
    final borderColor = selected ? colors.primary : colors.outlineVariant;
    final backgroundColor = type == AltayoCardType.info
        ? altayo.infoContainer
        : selected
        ? colors.primaryContainer
        : colors.surface;

    return Semantics(
      button: onTap != null,
      selected: selected,
      enabled: enabled,
      child: AnimatedContainer(
        duration: AltayoMotion.normal,
        curve: AltayoMotion.standard,
        decoration: BoxDecoration(
          color: enabled ? backgroundColor : altayo.surfaceMuted,
          borderRadius: AltayoRadius.card,
          border: Border.all(color: borderColor),
          boxShadow: AltayoElevation.shadow(
            colors.shadow.withValues(alpha: 0.08),
            elevation: selected
                ? AltayoElevation.level2
                : AltayoElevation.level1,
          ),
        ),
        child: Material(
          color: AltayoColors.transparent,
          borderRadius: AltayoRadius.card,
          child: InkWell(
            onTap: enabled ? onTap : null,
            borderRadius: AltayoRadius.card,
            child: Padding(
              padding: padding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_hasHeader) _CardHeader(card: this),
                  if (_hasHeader && child != null)
                    const SizedBox(height: AltayoSpacing.x2),
                  if (child != null) child!,
                  if (type == AltayoCardType.action && actionLabel != null) ...[
                    const SizedBox(height: AltayoSpacing.x2),
                    AltayoButton(
                      title: actionLabel!,
                      onTap: enabled ? onAction : null,
                      type: AltayoButtonType.secondary,
                      size: AltayoButtonSize.small,
                    ),
                  ],
                  if (footer != null) ...[
                    const SizedBox(height: AltayoSpacing.x2),
                    footer!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool get _hasHeader {
    return title != null ||
        subtitle != null ||
        leading != null ||
        trailing != null;
  }
}

class _CardHeader extends StatelessWidget {
  const _CardHeader({required this.card});

  final AltayoCard card;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (card.leading != null) ...[
          card.leading!,
          const SizedBox(width: AltayoSpacing.tileGap),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (card.title != null)
                Text(
                  card.title!,
                  style: context.textStyles.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              if (card.subtitle != null) ...[
                const SizedBox(height: AltayoSpacing.x0_5),
                Text(
                  card.subtitle!,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (card.trailing != null) ...[
          const SizedBox(width: AltayoSpacing.tileGap),
          card.trailing!,
        ],
      ],
    );
  }
}
