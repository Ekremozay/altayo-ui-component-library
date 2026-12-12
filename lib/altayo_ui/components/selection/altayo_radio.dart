import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoRadio<T> extends StatelessWidget {
  const AltayoRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.description,
    this.enabled = true,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final String? description;
  final bool enabled;

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: _selected,
      enabled: enabled,
      label: label,
      child: InkWell(
        onTap: enabled && onChanged != null ? () => onChanged!(value) : null,
        borderRadius: AltayoRadius.control,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AltayoSpacing.x1),
          child: Row(
            children: [
              AnimatedContainer(
                duration: AltayoMotion.fast,
                width: AltayoSpacing.x3,
                height: AltayoSpacing.x3,
                decoration: BoxDecoration(
                  borderRadius: AltayoRadius.round,
                  border: Border.all(
                    color: _selected
                        ? context.colors.primary
                        : context.colors.outline,
                    width: AltayoSpacing.strokeThin,
                  ),
                ),
                alignment: Alignment.center,
                child: AnimatedContainer(
                  duration: AltayoMotion.fast,
                  width: _selected ? AltayoSpacing.x1_5 : AltayoSpacing.none,
                  height: _selected ? AltayoSpacing.x1_5 : AltayoSpacing.none,
                  decoration: BoxDecoration(
                    color: enabled
                        ? context.colors.primary
                        : context.colors.onSurfaceVariant,
                    borderRadius: AltayoRadius.round,
                  ),
                ),
              ),
              if (label != null || description != null) ...[
                const SizedBox(width: AltayoSpacing.x1_5),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (label != null)
                        Text(label!, style: context.textStyles.titleSmall),
                      if (description != null) ...[
                        const SizedBox(height: AltayoSpacing.x0_5),
                        Text(description!, style: context.textStyles.bodySmall),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
