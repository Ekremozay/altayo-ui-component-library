import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoChipType { assist, filter, input }

class AltayoChip extends StatelessWidget {
  const AltayoChip({
    super.key,
    required this.label,
    this.type = AltayoChipType.assist,
    this.selected = false,
    this.enabled = true,
    this.leading,
    this.onSelected,
    this.onDeleted,
  });

  final String label;
  final AltayoChipType type;
  final bool selected;
  final bool enabled;
  final Widget? leading;
  final ValueChanged<bool>? onSelected;
  final VoidCallback? onDeleted;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected
        ? context.colors.primaryContainer
        : context.colors.surface;
    final foregroundColor = selected
        ? context.colors.onPrimaryContainer
        : context.colors.onSurface;

    return Semantics(
      button: onSelected != null || onDeleted != null,
      selected: selected,
      enabled: enabled,
      label: label,
      child: RawChip(
        label: Text(label),
        avatar: leading,
        selected: selected,
        onSelected: enabled && onSelected != null ? onSelected : null,
        onDeleted: enabled && type == AltayoChipType.input ? onDeleted : null,
        showCheckmark: type == AltayoChipType.filter,
        backgroundColor: backgroundColor,
        selectedColor: context.colors.primaryContainer,
        disabledColor: context.altayo.surfaceMuted,
        deleteIconColor: foregroundColor,
        checkmarkColor: foregroundColor,
        labelStyle: context.textStyles.labelMedium?.copyWith(
          color: enabled ? foregroundColor : context.colors.onSurfaceVariant,
        ),
        side: BorderSide(
          color: selected ? context.colors.primary : context.colors.outline,
        ),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(
          horizontal: AltayoSpacing.x1,
          vertical: AltayoSpacing.x0_5,
        ),
      ),
    );
  }
}
