import 'package:flutter/widgets.dart';

import '../../foundations/altayo_spacing.dart';
import '../selection/altayo_chip.dart';

class AltayoFilterOption<T> {
  const AltayoFilterOption({
    required this.value,
    required this.label,
    this.leading,
  });

  final T value;
  final String label;
  final Widget? leading;
}

class AltayoFilterChipGroup<T> extends StatelessWidget {
  const AltayoFilterChipGroup({
    super.key,
    required this.options,
    required this.selectedValues,
    required this.onChanged,
    this.multiSelect = true,
    this.spacing = AltayoSpacing.x1,
    this.runSpacing = AltayoSpacing.x1,
  });

  final List<AltayoFilterOption<T>> options;
  final Set<T> selectedValues;
  final ValueChanged<Set<T>> onChanged;
  final bool multiSelect;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      children: options.map((option) {
        final selected = selectedValues.contains(option.value);

        return AltayoChip(
          label: option.label,
          type: AltayoChipType.filter,
          selected: selected,
          leading: option.leading,
          onSelected: (nextSelected) {
            final nextValues = multiSelect ? {...selectedValues} : <T>{};

            if (nextSelected) {
              nextValues.add(option.value);
            } else {
              nextValues.remove(option.value);
            }

            onChanged(nextValues);
          },
        );
      }).toList(),
    );
  }
}
