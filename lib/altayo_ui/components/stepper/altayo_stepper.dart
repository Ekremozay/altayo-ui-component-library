import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoStepState { pending, active, complete, error }

class AltayoStepData {
  const AltayoStepData({
    required this.title,
    this.subtitle,
    this.state = AltayoStepState.pending,
  });

  final String title;
  final String? subtitle;
  final AltayoStepState state;
}

class AltayoStepper extends StatelessWidget {
  const AltayoStepper({
    super.key,
    required this.steps,
    this.currentIndex = 0,
    this.axis = Axis.horizontal,
  });

  final List<AltayoStepData> steps;
  final int currentIndex;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    if (axis == Axis.vertical) {
      return Column(
        children: List.generate(steps.length, (index) {
          return _StepRow(
            step: _resolvedStep(index),
            index: index,
            isLast: index == steps.length - 1,
            axis: axis,
          );
        }),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        return Expanded(
          child: _StepRow(
            step: _resolvedStep(index),
            index: index,
            isLast: index == steps.length - 1,
            axis: axis,
          ),
        );
      }),
    );
  }

  AltayoStepData _resolvedStep(int index) {
    final step = steps[index];
    if (step.state != AltayoStepState.pending) {
      return step;
    }
    if (index < currentIndex) {
      return AltayoStepData(
        title: step.title,
        subtitle: step.subtitle,
        state: AltayoStepState.complete,
      );
    }
    if (index == currentIndex) {
      return AltayoStepData(
        title: step.title,
        subtitle: step.subtitle,
        state: AltayoStepState.active,
      );
    }
    return step;
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.step,
    required this.index,
    required this.isLast,
    required this.axis,
  });

  final AltayoStepData step;
  final int index;
  final bool isLast;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final icon = _StepIcon(step: step, index: index);
    final text = _StepText(step: step, axis: axis);

    if (axis == Axis.vertical) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                icon,
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: AltayoSpacing.strokeThin,
                      color: context.colors.outline,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: AltayoSpacing.x1_5),
            Expanded(child: text),
          ],
        ),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            if (index > 0)
              Expanded(
                child: Container(
                  height: AltayoSpacing.strokeThin,
                  color: context.colors.outline,
                ),
              )
            else
              const Spacer(),
            icon,
            if (!isLast)
              Expanded(
                child: Container(
                  height: AltayoSpacing.strokeThin,
                  color: context.colors.outline,
                ),
              )
            else
              const Spacer(),
          ],
        ),
        const SizedBox(height: AltayoSpacing.x1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AltayoSpacing.x0_5),
          child: text,
        ),
      ],
    );
  }
}

class _StepText extends StatelessWidget {
  const _StepText({required this.step, required this.axis});

  final AltayoStepData step;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: axis == Axis.vertical
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          step.title,
          textAlign: axis == Axis.vertical ? TextAlign.start : TextAlign.center,
          style: context.textStyles.labelMedium?.copyWith(
            color: _foreground(context),
          ),
        ),
        if (step.subtitle != null) ...[
          const SizedBox(height: AltayoSpacing.x0_5),
          Text(
            step.subtitle!,
            textAlign: axis == Axis.vertical
                ? TextAlign.start
                : TextAlign.center,
            style: context.textStyles.bodySmall,
          ),
        ],
      ],
    );
  }

  Color _foreground(BuildContext context) {
    return switch (step.state) {
      AltayoStepState.active => context.colors.primary,
      AltayoStepState.complete => context.altayo.success,
      AltayoStepState.error => context.colors.error,
      AltayoStepState.pending => context.colors.onSurfaceVariant,
    };
  }
}

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.step, required this.index});

  final AltayoStepData step;
  final int index;

  @override
  Widget build(BuildContext context) {
    final background = switch (step.state) {
      AltayoStepState.active => context.colors.primary,
      AltayoStepState.complete => context.altayo.success,
      AltayoStepState.error => context.colors.error,
      AltayoStepState.pending => context.altayo.surfaceMuted,
    };
    final foreground = switch (step.state) {
      AltayoStepState.pending => context.colors.onSurfaceVariant,
      _ => context.colors.onPrimary,
    };

    return Container(
      width: AltayoSpacing.stepIconSize,
      height: AltayoSpacing.stepIconSize,
      decoration: BoxDecoration(
        color: background,
        borderRadius: AltayoRadius.round,
      ),
      alignment: Alignment.center,
      child: IconTheme(
        data: IconThemeData(color: foreground, size: AltayoSpacing.x2),
        child: switch (step.state) {
          AltayoStepState.complete => const Icon(Icons.check_rounded),
          AltayoStepState.error => const Icon(Icons.error_outline_rounded),
          _ => Text(
            '${index + 1}',
            style: context.textStyles.labelSmall?.copyWith(color: foreground),
          ),
        },
      ),
    );
  }
}
