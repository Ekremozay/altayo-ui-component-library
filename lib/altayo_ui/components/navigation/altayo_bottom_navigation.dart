import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_elevation.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoBottomNavVariant { standard, floating, minimal }

class AltayoBottomNavigationItem {
  const AltayoBottomNavigationItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.badge,
    this.semanticLabel,
  });

  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final Widget? badge;
  final String? semanticLabel;
}

class AltayoBottomNavigation extends StatelessWidget {
  const AltayoBottomNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.variant = AltayoBottomNavVariant.standard,
    this.showLabels = true,
  });

  final List<AltayoBottomNavigationItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final AltayoBottomNavVariant variant;
  final bool showLabels;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final isFloating = variant == AltayoBottomNavVariant.floating;
    final isMinimal = variant == AltayoBottomNavVariant.minimal;
    final radius = isFloating
        ? AltayoRadius.xl
        : isMinimal
        ? AltayoRadius.none
        : AltayoRadius.xl;

    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(
        left: isFloating ? AltayoSpacing.x2 : AltayoSpacing.none,
        right: isFloating ? AltayoSpacing.x2 : AltayoSpacing.none,
        bottom: isFloating ? AltayoSpacing.x1 : AltayoSpacing.none,
      ),
      child: Container(
        margin: EdgeInsets.only(
          bottom: bottomPadding > 0 ? AltayoSpacing.none : AltayoSpacing.x1,
        ),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: isMinimal
              ? BorderRadius.zero
              : BorderRadius.vertical(top: Radius.circular(radius)),
          border: isMinimal
              ? Border(top: BorderSide(color: context.colors.outlineVariant))
              : null,
          boxShadow: AltayoElevation.shadow(
            context.colors.shadow.withValues(alpha: 0.12),
            elevation: isMinimal
                ? AltayoElevation.none
                : AltayoElevation.level2,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isFloating ? AltayoSpacing.x2 : AltayoSpacing.x1,
            vertical: isFloating ? AltayoSpacing.x1_5 : AltayoSpacing.x1,
          ),
          child: Row(
            children: List.generate(items.length, (index) {
              return Expanded(
                child: _BottomNavigationButton(
                  item: items[index],
                  selected: index == currentIndex,
                  showLabel: showLabels && !isMinimal,
                  minimal: isMinimal,
                  onTap: () => onTap(index),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _BottomNavigationButton extends StatelessWidget {
  const _BottomNavigationButton({
    required this.item,
    required this.selected,
    required this.showLabel,
    required this.minimal,
    required this.onTap,
  });

  final AltayoBottomNavigationItem item;
  final bool selected;
  final bool showLabel;
  final bool minimal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final selectedColor = context.colors.primary;
    final idleColor = context.colors.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: item.semanticLabel ?? item.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: AltayoRadius.control,
        child: AnimatedContainer(
          duration: AltayoMotion.fast,
          curve: AltayoMotion.standard,
          padding: EdgeInsets.symmetric(
            horizontal: minimal ? AltayoSpacing.x1 : AltayoSpacing.x1_5,
            vertical: AltayoSpacing.x1,
          ),
          decoration: BoxDecoration(
            color: selected && !minimal
                ? selectedColor.withValues(alpha: 0.12)
                : AltayoColors.transparent,
            borderRadius: AltayoRadius.control,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    selected ? item.activeIcon ?? item.icon : item.icon,
                    color: selected ? selectedColor : idleColor,
                    size: AltayoSpacing.x3,
                  ),
                  if (item.badge != null)
                    PositionedDirectional(
                      top: -AltayoSpacing.x0_5,
                      end: -AltayoSpacing.x1,
                      child: item.badge!,
                    ),
                ],
              ),
              if (showLabel) ...[
                const SizedBox(height: AltayoSpacing.x0_5),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: selected ? selectedColor : idleColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
