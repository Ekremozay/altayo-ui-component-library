import 'package:flutter/widgets.dart';

import '../../foundations/altayo_icons.dart';
import '../../foundations/altayo_radius.dart';
import '../../foundations/altayo_spacing.dart';
import '../feedback/altayo_skeleton.dart';
import '../icons/altayo_icon_mark.dart';

enum AltayoImageShape { rectangle, rounded, circle }

class AltayoImage extends StatelessWidget {
  const AltayoImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.shape = AltayoImageShape.rounded,
    this.semanticLabel,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final AltayoImageShape shape;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final radius = switch (shape) {
      AltayoImageShape.rectangle => BorderRadius.zero,
      AltayoImageShape.rounded => AltayoRadius.card,
      AltayoImageShape.circle => AltayoRadius.round,
    };

    final image = imageUrl.trim().isEmpty
        ? _AltayoImageFallback(width: width, height: height)
        : Image.network(
            imageUrl,
            width: width,
            height: height,
            fit: fit,
            semanticLabel: semanticLabel,
            loadingBuilder: (context, child, progress) {
              if (progress == null) {
                return child;
              }
              return AltayoSkeleton(
                width: width,
                height: height ?? AltayoSpacing.x10,
                borderRadius: shape == AltayoImageShape.circle
                    ? AltayoRadius.pill
                    : AltayoRadius.md,
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return _AltayoImageFallback(width: width, height: height);
            },
          );

    return ClipRRect(borderRadius: radius, child: image);
  }
}

class _AltayoImageFallback extends StatelessWidget {
  const _AltayoImageFallback({this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? AltayoSpacing.x10,
      child: const Center(
        child: AltayoIconMark(
          icon: AltayoIcons.imageOutlined,
          tone: AltayoIconMarkTone.info,
          size: AltayoIconMarkSize.small,
          semanticLabel: 'Image unavailable',
        ),
      ),
    );
  }
}
