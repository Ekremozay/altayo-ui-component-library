import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoOtpField extends StatefulWidget {
  const AltayoOtpField({
    super.key,
    this.length = 6,
    this.onChanged,
    this.onCompleted,
    this.enabled = true,
    this.obscureText = false,
    this.autofocus = false,
    this.keyboardType = TextInputType.number,
  });

  final int length;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final bool enabled;
  final bool obscureText;
  final bool autofocus;
  final TextInputType keyboardType;

  @override
  State<AltayoOtpField> createState() => _AltayoOtpFieldState();
}

class _AltayoOtpFieldState extends State<AltayoOtpField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.length, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              end: index == widget.length - 1
                  ? AltayoSpacing.none
                  : AltayoSpacing.x1,
            ),
            child: _OtpBox(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              autofocus: widget.autofocus && index == 0,
              enabled: widget.enabled,
              obscureText: widget.obscureText,
              keyboardType: widget.keyboardType,
              onChanged: (value) => _handleChanged(index, value),
              onBackspaceOnEmpty: () => _focusPrevious(index),
            ),
          ),
        );
      }),
    );
  }

  void _handleChanged(int index, String value) {
    if (value.length > 1) {
      _handlePaste(value);
      return;
    }

    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    final code = _code;
    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  void _handlePaste(String value) {
    final chars = value.characters.take(widget.length).toList();
    for (var i = 0; i < widget.length; i++) {
      _controllers[i].text = i < chars.length ? chars[i] : '';
    }
    final nextIndex = chars.length >= widget.length
        ? widget.length - 1
        : chars.length;
    _focusNodes[nextIndex].requestFocus();
    final code = _code;
    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      widget.onCompleted?.call(code);
    }
  }

  void _focusPrevious(int index) {
    if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  String get _code => _controllers.map((controller) => controller.text).join();
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.autofocus,
    required this.enabled,
    required this.obscureText,
    required this.keyboardType,
    required this.onChanged,
    required this.onBackspaceOnEmpty,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool autofocus;
  final bool enabled;
  final bool obscureText;
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackspaceOnEmpty;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.backspace &&
            controller.text.isEmpty) {
          onBackspaceOnEmpty();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: AltayoMotion.fast,
        curve: AltayoMotion.standard,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          autofocus: autofocus,
          enabled: enabled,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textAlign: TextAlign.center,
          style: context.textStyles.titleLarge,
          inputFormatters: [LengthLimitingTextInputFormatter(1)],
          decoration: InputDecoration(
            counterText: '',
            contentPadding: const EdgeInsets.symmetric(
              vertical: AltayoSpacing.x2,
            ),
            border: const OutlineInputBorder(
              borderRadius: AltayoRadius.control,
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
