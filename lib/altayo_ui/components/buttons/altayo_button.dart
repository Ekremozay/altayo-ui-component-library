import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_colors.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoButtonType { primary, secondary, outline, text }

enum AltayoButtonSize { small, medium, large }

class AltayoButton extends StatelessWidget {
  const AltayoButton({
    super.key,
    required this.title,
    required this.onTap,
    this.type = AltayoButtonType.primary,
    this.size = AltayoButtonSize.medium,
    this.loading = false,
    this.enabled = true,
    this.fullWidth = true,
    this.leading,
    this.trailing,
    this.semanticLabel,
  });

  const AltayoButton.loading({
    super.key,
    required this.title,
    this.type = AltayoButtonType.primary,
    this.size = AltayoButtonSize.medium,
    this.fullWidth = true,
    this.leading,
    this.trailing,
    this.semanticLabel,
  }) : onTap = null,
       loading = true,
       enabled = true;

  final String title;
  final VoidCallback? onTap;
  final AltayoButtonType type;
  final AltayoButtonSize size;
  final bool loading;
  final bool enabled;
  final bool fullWidth;
  final Widget? leading;
  final Widget? trailing;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final metrics = _AltayoButtonMetrics.fromSize(size);
    final style = _styleFor(context, metrics);
    final child = AnimatedSwitcher(
      duration: AltayoMotion.fast,
      switchInCurve: AltayoMotion.entrance,
      switchOutCurve: AltayoMotion.standard,
      child: loading
          ? _LoadingContent(
              key: const ValueKey('loading'),
              title: title,
              metrics: metrics,
              color: _foregroundColor(context),
            )
          : _ButtonContent(
              key: const ValueKey('content'),
              title: title,
              leading: leading,
              trailing: trailing,
              metrics: metrics,
            ),
    );

    final button = TextButton(
      onPressed: enabled && !loading ? onTap : null,
      style: style,
      child: child,
    );

    return Semantics(
      button: true,
      label: semanticLabel ?? title,
      enabled: enabled && !loading,
      child: fullWidth
          ? SizedBox(width: double.infinity, child: button)
          : button,
    );
  }

  ButtonStyle _styleFor(BuildContext context, _AltayoButtonMetrics metrics) {
    final colors = context.colors;
    final textStyle = switch (size) {
      AltayoButtonSize.small => context.textStyles.labelMedium,
      AltayoButtonSize.medium => context.textStyles.labelLarge,
      AltayoButtonSize.large => context.textStyles.labelLarge,
    };

    return ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(0, metrics.height)),
      padding: WidgetStatePropertyAll(metrics.padding),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      animationDuration: AltayoMotion.fast,
      textStyle: WidgetStatePropertyAll(textStyle),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: AltayoRadius.control),
      ),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return _foregroundColor(context).withValues(alpha: 0.08);
        }
        return null;
      }),
      side: WidgetStateProperty.resolveWith((states) {
        if (type != AltayoButtonType.outline) {
          return BorderSide.none;
        }
        final color = states.contains(WidgetState.disabled)
            ? colors.outlineVariant
            : colors.primary;
        return BorderSide(color: color);
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return switch (type) {
            AltayoButtonType.outline ||
            AltayoButtonType.text => AltayoColors.transparent,
            AltayoButtonType.primary ||
            AltayoButtonType.secondary => colors.outlineVariant,
          };
        }

        return switch (type) {
          AltayoButtonType.primary => colors.primary,
          AltayoButtonType.secondary => colors.secondaryContainer,
          AltayoButtonType.outline ||
          AltayoButtonType.text => AltayoColors.transparent,
        };
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return colors.onSurfaceVariant;
        }
        return _foregroundColor(context);
      }),
    );
  }

  Color _foregroundColor(BuildContext context) {
    final colors = context.colors;
    return switch (type) {
      AltayoButtonType.primary => colors.onPrimary,
      AltayoButtonType.secondary => colors.onSecondaryContainer,
      AltayoButtonType.outline || AltayoButtonType.text => colors.primary,
    };
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    super.key,
    required this.title,
    required this.metrics,
    this.leading,
    this.trailing,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;
  final _AltayoButtonMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leading != null) ...[
          IconTheme.merge(
            data: IconThemeData(size: metrics.iconSize),
            child: leading!,
          ),
          SizedBox(width: metrics.gap),
        ],
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
        if (trailing != null) ...[
          SizedBox(width: metrics.gap),
          IconTheme.merge(
            data: IconThemeData(size: metrics.iconSize),
            child: trailing!,
          ),
        ],
      ],
    );
  }
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent({
    super.key,
    required this.title,
    required this.metrics,
    required this.color,
  });

  final String title;
  final _AltayoButtonMetrics metrics;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox.square(
          dimension: metrics.spinnerSize,
          child: CircularProgressIndicator(
            strokeWidth: metrics.spinnerStroke,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
        SizedBox(width: metrics.gap),
        Flexible(
          child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _AltayoButtonMetrics {
  const _AltayoButtonMetrics({
    required this.height,
    required this.padding,
    required this.iconSize,
    required this.spinnerSize,
    required this.spinnerStroke,
    required this.gap,
  });

  final double height;
  final EdgeInsets padding;
  final double iconSize;
  final double spinnerSize;
  final double spinnerStroke;
  final double gap;

  static _AltayoButtonMetrics fromSize(AltayoButtonSize size) {
    return switch (size) {
      AltayoButtonSize.small => const _AltayoButtonMetrics(
        height: AltayoSpacing.x5,
        padding: EdgeInsets.symmetric(horizontal: AltayoSpacing.x2),
        iconSize: AltayoSpacing.x2,
        spinnerSize: AltayoSpacing.x2,
        spinnerStroke: AltayoSpacing.strokeThin,
        gap: AltayoSpacing.x1,
      ),
      AltayoButtonSize.medium => const _AltayoButtonMetrics(
        height: AltayoSpacing.x6,
        padding: EdgeInsets.symmetric(horizontal: AltayoSpacing.x2_5),
        iconSize: AltayoSpacing.x2_5,
        spinnerSize: AltayoSpacing.x2_5,
        spinnerStroke: AltayoSpacing.strokeThin,
        gap: AltayoSpacing.x1,
      ),
      AltayoButtonSize.large => const _AltayoButtonMetrics(
        height: AltayoSpacing.x7,
        padding: EdgeInsets.symmetric(horizontal: AltayoSpacing.x3),
        iconSize: AltayoSpacing.x3,
        spinnerSize: AltayoSpacing.x3,
        spinnerStroke: AltayoSpacing.strokeMedium,
        gap: AltayoSpacing.x1_5,
      ),
    };
  }
}
