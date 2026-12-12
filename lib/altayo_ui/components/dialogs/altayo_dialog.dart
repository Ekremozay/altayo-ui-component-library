import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../buttons/altayo_button.dart';

enum AltayoDialogType { info, success, warning, error }

class AltayoDialogAction {
  const AltayoDialogAction({
    required this.label,
    required this.onPressed,
    this.type = AltayoButtonType.text,
  });

  final String label;
  final VoidCallback? onPressed;
  final AltayoButtonType type;
}

class AltayoDialog extends StatelessWidget {
  const AltayoDialog({
    super.key,
    required this.title,
    this.message,
    this.content,
    this.type = AltayoDialogType.info,
    this.actions = const [],
    this.icon,
  });

  final String title;
  final String? message;
  final Widget? content;
  final AltayoDialogType type;
  final List<AltayoDialogAction> actions;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final accent = _accentFor(context);
    final foreground = _foregroundFor(context);

    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AltayoSpacing.dialogMaxWidth,
        ),
        child: Padding(
          padding: AltayoSpacing.cardPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AltayoSpacing.x1),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: AltayoRadius.control,
                    ),
                    child: IconTheme.merge(
                      data: IconThemeData(color: foreground),
                      child: icon ?? Icon(_iconFor(type)),
                    ),
                  ),
                  const SizedBox(width: AltayoSpacing.x1_5),
                  Expanded(
                    child: Text(title, style: context.textStyles.titleLarge),
                  ),
                ],
              ),
              if (message != null) ...[
                const SizedBox(height: AltayoSpacing.x2),
                Text(
                  message!,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
              if (content != null) ...[
                const SizedBox(height: AltayoSpacing.x2),
                content!,
              ],
              if (actions.isNotEmpty) ...[
                const SizedBox(height: AltayoSpacing.x3),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: AltayoSpacing.x1,
                  runSpacing: AltayoSpacing.x1,
                  children: actions.map((action) {
                    return AltayoButton(
                      title: action.label,
                      onTap: action.onPressed,
                      type: action.type,
                      size: AltayoButtonSize.small,
                      fullWidth: false,
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _accentFor(BuildContext context) {
    return switch (type) {
      AltayoDialogType.info => context.altayo.infoContainer,
      AltayoDialogType.success => context.altayo.successContainer,
      AltayoDialogType.warning => context.altayo.warningContainer,
      AltayoDialogType.error => context.colors.errorContainer,
    };
  }

  Color _foregroundFor(BuildContext context) {
    return switch (type) {
      AltayoDialogType.info => context.altayo.onInfoContainer,
      AltayoDialogType.success => context.altayo.onSuccessContainer,
      AltayoDialogType.warning => context.altayo.onWarningContainer,
      AltayoDialogType.error => context.colors.onErrorContainer,
    };
  }

  IconData _iconFor(AltayoDialogType type) {
    return switch (type) {
      AltayoDialogType.info => Icons.info_outline_rounded,
      AltayoDialogType.success => Icons.check_circle_outline_rounded,
      AltayoDialogType.warning => Icons.warning_amber_rounded,
      AltayoDialogType.error => Icons.error_outline_rounded,
    };
  }
}

Future<T?> showAltayoDialog<T>({
  required BuildContext context,
  required String title,
  String? message,
  Widget? content,
  AltayoDialogType type = AltayoDialogType.info,
  List<AltayoDialogAction> actions = const [],
  Widget? icon,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) {
      return AltayoDialog(
        title: title,
        message: message,
        content: content,
        type: type,
        actions: actions,
        icon: icon,
      );
    },
  );
}
