import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoInputType { text, password, search }

class AltayoTextField extends StatefulWidget {
  const AltayoTextField({
    super.key,
    this.type = AltayoInputType.text,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.maxLines = 1,
    this.minLines,
  });

  const AltayoTextField.password({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
  }) : type = AltayoInputType.password,
       keyboardType = TextInputType.visiblePassword,
       autocorrect = false,
       enableSuggestions = false,
       maxLines = 1,
       minLines = null;

  const AltayoTextField.search({
    super.key,
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.suffix,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction = TextInputAction.search,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
  }) : type = AltayoInputType.search,
       prefixIcon = const Icon(Icons.search_rounded),
       keyboardType = TextInputType.text,
       autocorrect = true,
       enableSuggestions = true,
       maxLines = 1,
       minLines = null;

  final AltayoInputType type;
  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffix;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final bool autocorrect;
  final bool enableSuggestions;
  final int? maxLines;
  final int? minLines;

  @override
  State<AltayoTextField> createState() => _AltayoTextFieldState();
}

class _AltayoTextFieldState extends State<AltayoTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.type == AltayoInputType.password;
  }

  @override
  Widget build(BuildContext context) {
    final suffixIcon = switch (widget.type) {
      AltayoInputType.password => IconButton(
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
        ),
        tooltip: _obscureText ? 'Show password' : 'Hide password',
        onPressed: widget.enabled
            ? () => setState(() => _obscureText = !_obscureText)
            : null,
      ),
      AltayoInputType.search when widget.controller != null =>
        _SearchClearButton(
          controller: widget.controller!,
          onChanged: widget.onChanged,
        ),
      _ => widget.suffix,
    };

    return TextFormField(
      controller: widget.controller,
      initialValue: widget.controller == null ? widget.initialValue : null,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      autocorrect: widget.autocorrect,
      enableSuggestions: widget.enableSuggestions,
      obscureText: _obscureText,
      maxLines: widget.type == AltayoInputType.password ? 1 : widget.maxLines,
      minLines: widget.minLines,
      style: context.textStyles.bodyLarge,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        helperText: widget.helperText,
        errorText: widget.errorText,
        prefixIcon: widget.prefixIcon == null
            ? null
            : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AltayoSpacing.x0_5,
                ),
                child: IconTheme.merge(
                  data: IconThemeData(color: context.colors.onSurfaceVariant),
                  child: widget.prefixIcon!,
                ),
              ),
        suffixIcon: suffixIcon,
      ),
    );
  }
}

class _SearchClearButton extends StatefulWidget {
  const _SearchClearButton({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  State<_SearchClearButton> createState() => _SearchClearButtonState();
}

class _SearchClearButtonState extends State<_SearchClearButton> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleChange);
  }

  @override
  void didUpdateWidget(covariant _SearchClearButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleChange);
      widget.controller.addListener(_handleChange);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleChange);
    super.dispose();
  }

  void _handleChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.controller.text.isEmpty) {
      return const SizedBox.shrink();
    }

    return IconButton(
      icon: const Icon(Icons.close_rounded),
      tooltip: 'Clear search',
      onPressed: () {
        widget.controller.clear();
        widget.onChanged?.call(widget.controller.text);
      },
    );
  }
}
