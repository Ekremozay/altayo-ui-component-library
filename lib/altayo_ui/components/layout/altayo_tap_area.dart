import 'package:flutter/material.dart';

import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_radius.dart';

class AltayoTapArea extends StatelessWidget {
  const AltayoTapArea({
    super.key,
    required this.child,
    this.onTap,
    this.padding = EdgeInsets.zero,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: Material(
        color: AltayoColors.transparent,
        borderRadius: AltayoRadius.control,
        child: InkWell(
          onTap: onTap,
          borderRadius: AltayoRadius.control,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
