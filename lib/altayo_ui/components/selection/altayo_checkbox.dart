import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoCheckbox extends StatelessWidget {
  const AltayoCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.description,
    this.enabled = true,
    this.tristate = false,
  });

  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String? label;
  final String? description;
  final bool enabled;
  final bool tristate;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: value,
      onChanged: enabled ? onChanged : null,
      tristate: tristate,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
      title: label == null
          ? null
          : Text(label!, style: context.textStyles.titleSmall),
      subtitle: description == null
          ? null
          : Padding(
              padding: const EdgeInsets.only(top: AltayoSpacing.x0_5),
              child: Text(description!, style: context.textStyles.bodySmall),
            ),
    );
  }
}
