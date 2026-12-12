import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoListTile extends StatelessWidget {
  const AltayoListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.badge,
    this.onTap,
    this.selected = false,
    this.enabled = true,
    this.dense = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? badge;
  final VoidCallback? onTap;
  final bool selected;
  final bool enabled;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final minHeight = dense ? AltayoSpacing.x7 : AltayoSpacing.x8;

    return Semantics(
      button: onTap != null,
      selected: selected,
      enabled: enabled,
      child: AnimatedContainer(
        duration: AltayoMotion.fast,
        curve: AltayoMotion.standard,
        constraints: BoxConstraints(minHeight: minHeight),
        decoration: BoxDecoration(
          color: selected ? colors.primaryContainer : AltayoColors.transparent,
          borderRadius: AltayoRadius.control,
        ),
        child: Material(
          color: AltayoColors.transparent,
          borderRadius: AltayoRadius.control,
          child: InkWell(
            onTap: enabled ? onTap : null,
            borderRadius: AltayoRadius.control,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AltayoSpacing.x2,
                vertical: dense ? AltayoSpacing.x1 : AltayoSpacing.x1_5,
              ),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: AltayoSpacing.tileGap),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textStyles.titleSmall?.copyWith(
                                  color: enabled
                                      ? colors.onSurface
                                      : colors.onSurfaceVariant,
                                ),
                              ),
                            ),
                            if (badge != null) ...[
                              const SizedBox(width: AltayoSpacing.x1),
                              badge!,
                            ],
                          ],
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: AltayoSpacing.x0_5),
                          Text(
                            subtitle!,
                            maxLines: dense ? 1 : 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.textStyles.bodySmall,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: AltayoSpacing.tileGap),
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
}
