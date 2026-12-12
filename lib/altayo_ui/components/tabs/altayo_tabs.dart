import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoTabItem {
  const AltayoTabItem({required this.label, required this.child, this.icon});

  final String label;
  final Widget child;
  final Widget? icon;
}

class AltayoTabs extends StatelessWidget {
  const AltayoTabs({
    super.key,
    required this.tabs,
    this.initialIndex = 0,
    this.isScrollable = false,
  });

  final List<AltayoTabItem> tabs;
  final int initialIndex;
  final bool isScrollable;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialIndex,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: context.altayo.surfaceMuted,
              borderRadius: AltayoRadius.control,
            ),
            child: TabBar(
              isScrollable: isScrollable,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: AltayoColors.transparent,
              indicator: BoxDecoration(
                color: context.colors.surface,
                borderRadius: AltayoRadius.control,
                border: Border.all(color: context.colors.outline),
              ),
              labelColor: context.colors.primary,
              unselectedLabelColor: context.colors.onSurfaceVariant,
              labelStyle: context.textStyles.labelMedium,
              tabs: tabs.map((item) {
                if (item.icon == null) {
                  return Tab(text: item.label);
                }
                return Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      item.icon!,
                      const SizedBox(width: AltayoSpacing.x1),
                      Text(item.label),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AltayoSpacing.x2),
          Expanded(
            child: TabBarView(
              children: tabs.map((item) => item.child).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
