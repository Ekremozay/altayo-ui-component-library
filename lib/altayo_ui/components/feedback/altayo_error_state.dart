import 'package:flutter/widgets.dart';

import '../../foundations/altayo_icons.dart';
import '../icons/altayo_icon.dart';
import 'altayo_empty_state.dart';

class AltayoErrorState extends StatelessWidget {
  const AltayoErrorState({
    super.key,
    this.title = 'Something went wrong',
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return AltayoEmptyState(
      title: title,
      message: message,
      icon: const AltayoIcon(
        AltayoIcons.errorOutline,
        tone: AltayoIconTone.error,
      ),
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}
