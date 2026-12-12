import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoModalSheet {
  const AltayoModalSheet._();

  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AltayoRadius.sheet),
      builder: (context) =>
          Padding(padding: AltayoSpacing.cardPadding, child: builder(context)),
    );
  }
}
