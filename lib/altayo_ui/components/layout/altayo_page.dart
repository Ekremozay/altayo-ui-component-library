import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoFloatingActionLocation { endFloat, centerFloat }

class AltayoPage extends StatelessWidget {
  const AltayoPage({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionLocation,
    this.floatingActionButtonLocation,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
    this.extendBody = false,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final AltayoFloatingActionLocation? floatingActionLocation;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;
  final bool extendBody;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor ?? context.colors.surface,
      appBar: appBar,
      body: body,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation:
          floatingActionButtonLocation ?? _materialActionLocation,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      extendBody: extendBody,
    );
  }

  FloatingActionButtonLocation? get _materialActionLocation {
    return switch (floatingActionLocation) {
      AltayoFloatingActionLocation.endFloat =>
        FloatingActionButtonLocation.endFloat,
      AltayoFloatingActionLocation.centerFloat =>
        FloatingActionButtonLocation.centerFloat,
      null => null,
    };
  }
}

class AltayoLayout extends StatelessWidget {
  const AltayoLayout({
    super.key,
    required this.child,
    this.padding = AltayoSpacing.screenPadding,
    this.safeArea = true,
    this.scrollable = false,
    this.alignment,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool safeArea;
  final bool scrollable;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    Widget current = Padding(padding: padding, child: child);

    if (alignment != null) {
      current = Align(alignment: alignment!, child: current);
    }

    if (safeArea) {
      current = SafeArea(child: current);
    }

    if (scrollable) {
      current = SingleChildScrollView(child: current);
    }

    return current;
  }
}
