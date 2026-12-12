import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_motion.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';

class AltayoSkeleton extends StatefulWidget {
  const AltayoSkeleton({
    super.key,
    this.width,
    this.height = AltayoSpacing.x2,
    this.borderRadius = AltayoRadius.sm,
  });

  const AltayoSkeleton.circle({super.key, required double size})
    : width = size,
      height = size,
      borderRadius = AltayoRadius.pill;

  final double? width;
  final double height;
  final double borderRadius;

  @override
  State<AltayoSkeleton> createState() => _AltayoSkeletonState();
}

class _AltayoSkeletonState extends State<AltayoSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AltayoMotion.shimmer,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: AltayoMotion.shimmerStops,
              colors: [
                context.altayo.skeletonBase,
                context.altayo.skeletonHighlight,
                context.altayo.skeletonBase,
              ],
              transform: _SlidingGradientTransform(_controller.value),
            ),
          ),
        );
      },
    );
  }
}

class AltayoSkeletonList extends StatelessWidget {
  const AltayoSkeletonList({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(itemCount, (index) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: index == itemCount - 1
                ? AltayoSpacing.none
                : AltayoSpacing.x1_5,
          ),
          child: Row(
            children: const [
              AltayoSkeleton.circle(size: AltayoSpacing.x6),
              SizedBox(width: AltayoSpacing.x1_5),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AltayoSkeleton(height: AltayoSpacing.x2),
                    SizedBox(height: AltayoSpacing.x1),
                    FractionallySizedBox(
                      widthFactor: 0.7,
                      alignment: Alignment.centerLeft,
                      child: AltayoSkeleton(height: AltayoSpacing.x1_5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform(this.value);

  final double value;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(
      bounds.width *
          (value * AltayoMotion.shimmerTravelMultiplier -
              AltayoMotion.shimmerTravelOffset),
      AltayoSpacing.none,
      AltayoSpacing.none,
    );
  }
}
