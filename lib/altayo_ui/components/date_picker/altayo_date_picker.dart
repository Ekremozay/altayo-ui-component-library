import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../inputs/altayo_text_field.dart';

class AltayoDatePickerField extends StatelessWidget {
  const AltayoDatePickerField({
    super.key,
    required this.onChanged,
    this.value,
    this.label,
    this.hint,
    this.firstDate,
    this.lastDate,
    this.enabled = true,
    this.helperText,
    this.errorText,
  });

  final DateTime? value;
  final ValueChanged<DateTime?> onChanged;
  final String? label;
  final String? hint;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final bool enabled;
  final String? helperText;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: _formatDate(context, value));
    final field = AltayoTextField(
      controller: controller,
      label: label,
      hint: hint,
      helperText: helperText,
      errorText: errorText,
      readOnly: true,
      enabled: enabled,
      prefixIcon: const Icon(Icons.calendar_today_outlined),
      suffix: value == null
          ? null
          : IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Clear date',
              onPressed: enabled ? () => onChanged(null) : null,
            ),
      onChanged: (_) {},
    );

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: enabled ? () => _pickDate(context) : null,
      child: AbsorbPointer(child: field),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? now,
      firstDate: firstDate ?? DateTime(now.year - 100),
      lastDate: lastDate ?? DateTime(now.year + 100),
      builder: (context, child) {
        return Theme(
          data: context.theme,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
    onChanged(picked);
  }

  String _formatDate(BuildContext context, DateTime? date) {
    if (date == null) {
      return '';
    }
    return MaterialLocalizations.of(context).formatCompactDate(date);
  }
}
