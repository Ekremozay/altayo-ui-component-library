import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoSwitch extends StatelessWidget {
  const AltayoSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.description,
    this.enabled = true,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final String? description;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final control = Switch(value: value, onChanged: enabled ? onChanged : null);

    if (label == null && description == null) {
      return control;
    }

    return Semantics(
      toggled: value,
      enabled: enabled,
      label: label,
      child: InkWell(
        onTap: enabled && onChanged != null ? () => onChanged!(!value) : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AltayoSpacing.x1),
          child: Row(
            children: [
              Expanded(
                child: _SelectionText(label: label, description: description),
              ),
              const SizedBox(width: AltayoSpacing.x1),
              control,
            ],
          ),
        ),
      ),
    );
  }
}

class _SelectionText extends StatelessWidget {
  const _SelectionText({required this.label, required this.description});

  final String? label;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) Text(label!, style: context.textStyles.titleSmall),
        if (description != null) ...[
          const SizedBox(height: AltayoSpacing.x0_5),
          Text(description!, style: context.textStyles.bodySmall),
        ],
      ],
    );
  }
}
