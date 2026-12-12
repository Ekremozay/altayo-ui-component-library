import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';

class AltayoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AltayoAppBar({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.centerTitle,
    this.showBackButton = true,
    this.onBack,
    this.bottom,
    this.elevation,
    this.backgroundColor,
    this.foregroundColor,
  });

  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool? centerTitle;
  final bool showBackButton;
  final VoidCallback? onBack;
  final PreferredSizeWidget? bottom;
  final double? elevation;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title:
          titleWidget ??
          (title == null
              ? null
              : Text(title!, maxLines: 1, overflow: TextOverflow.ellipsis)),
      actions: actions,
      leading: leading ?? _leadingFor(context),
      centerTitle: centerTitle ?? context.theme.appBarTheme.centerTitle,
      automaticallyImplyLeading: false,
      bottom: bottom,
      elevation: elevation ?? context.theme.appBarTheme.elevation,
      backgroundColor:
          backgroundColor ?? context.theme.appBarTheme.backgroundColor,
      foregroundColor:
          foregroundColor ?? context.theme.appBarTheme.foregroundColor,
      surfaceTintColor: context.theme.appBarTheme.surfaceTintColor,
    );
  }

  Widget? _leadingFor(BuildContext context) {
    if (!showBackButton || !Navigator.canPop(context)) {
      return null;
    }

    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded),
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
      onPressed: onBack ?? () => Navigator.maybePop(context),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
