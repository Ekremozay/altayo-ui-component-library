import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../buttons/altayo_button.dart';

class AltayoEmptyState extends StatelessWidget {
  const AltayoEmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AltayoSpacing.cardPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AltayoSpacing.x2),
              decoration: BoxDecoration(
                color: context.altayo.surfaceMuted,
                borderRadius: AltayoRadius.round,
              ),
              child: IconTheme.merge(
                data: IconThemeData(
                  color: context.colors.onSurfaceVariant,
                  size: AltayoSpacing.x4,
                ),
                child: icon ?? const Icon(Icons.inbox_outlined),
              ),
            ),
            const SizedBox(height: AltayoSpacing.x2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textStyles.titleLarge,
            ),
            if (message != null) ...[
              const SizedBox(height: AltayoSpacing.x1),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: context.textStyles.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: AltayoSpacing.x3),
              AltayoButton(
                title: actionLabel!,
                onTap: onAction,
                type: AltayoButtonType.primary,
                fullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
