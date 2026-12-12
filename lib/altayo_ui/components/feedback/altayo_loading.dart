import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoLoadingSize { small, medium, large }

class AltayoLoadingIndicator extends StatelessWidget {
  const AltayoLoadingIndicator({
    super.key,
    this.size = AltayoLoadingSize.medium,
    this.label,
  });

  final AltayoLoadingSize size;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final dimension = switch (size) {
      AltayoLoadingSize.small => AltayoSpacing.x2,
      AltayoLoadingSize.medium => AltayoSpacing.x3,
      AltayoLoadingSize.large => AltayoSpacing.x4,
    };

    final indicator = SizedBox.square(
      dimension: dimension,
      child: CircularProgressIndicator(
        strokeWidth: size == AltayoLoadingSize.large
            ? AltayoSpacing.strokeThick
            : AltayoSpacing.strokeThin,
      ),
    );

    if (label == null) {
      return Center(child: indicator);
    }

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          indicator,
          const SizedBox(height: AltayoSpacing.x1_5),
          Text(
            label!,
            textAlign: TextAlign.center,
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
