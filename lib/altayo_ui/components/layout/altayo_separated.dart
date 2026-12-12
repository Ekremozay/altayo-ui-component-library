import 'package:flutter/widgets.dart';

import '../../foundations/altayo_spacing.dart';

class AltayoSeparatedColumn extends StatelessWidget {
  const AltayoSeparatedColumn({
    super.key,
    required this.children,
    this.spacing = AltayoSpacing.x1_5,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.min,
  });

  final List<Widget> children;
  final double spacing;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: _separate(children, SizedBox(height: spacing)),
    );
  }
}

class AltayoSeparatedRow extends StatelessWidget {
  const AltayoSeparatedRow({
    super.key,
    required this.children,
    this.spacing = AltayoSpacing.x1_5,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
  });

  final List<Widget> children;
  final double spacing;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: _separate(children, SizedBox(width: spacing)),
    );
  }
}

List<Widget> _separate(List<Widget> children, Widget separator) {
  return [
    for (var index = 0; index < children.length; index++) ...[
      children[index],
      if (index != children.length - 1) separator,
    ],
  ];
}
