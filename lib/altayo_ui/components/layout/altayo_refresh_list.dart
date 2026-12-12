import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';

class AltayoRefreshList extends StatelessWidget {
  const AltayoRefreshList({
    super.key,
    required this.children,
    required this.onRefresh,
    this.refreshKey,
  });

  final List<Widget> children;
  final RefreshCallback onRefresh;
  final Key? refreshKey;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: refreshKey,
      onRefresh: onRefresh,
      color: context.colors.primary,
      child: ListView(children: children),
    );
  }
}
