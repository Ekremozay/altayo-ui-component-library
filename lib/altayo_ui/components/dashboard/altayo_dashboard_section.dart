import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';
import '../buttons/altayo_button.dart';
import '../cards/altayo_card.dart';

class AltayoDashboardSection extends StatelessWidget {
  const AltayoDashboardSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.footer,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return AltayoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: context.textStyles.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: AltayoSpacing.x0_5),
                      Text(
                        subtitle!,
                        style: context.textStyles.bodySmall?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (actionLabel != null) ...[
                const SizedBox(width: AltayoSpacing.x1),
                AltayoButton(
                  title: actionLabel!,
                  onTap: onAction,
                  type: AltayoButtonType.text,
                  size: AltayoButtonSize.small,
                  fullWidth: false,
                ),
              ],
            ],
          ),
          const SizedBox(height: AltayoSpacing.x2),
          child,
          if (footer != null) ...[
            const SizedBox(height: AltayoSpacing.x2),
            footer!,
          ],
        ],
      ),
    );
  }
}
