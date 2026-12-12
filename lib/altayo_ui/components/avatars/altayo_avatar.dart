import 'package:flutter/material.dart';

import '../../extensions/altayo_context_extensions.dart';
import '../../foundations/altayo_spacing.dart';

enum AltayoAvatarSize { small, medium, large }

class AltayoAvatar extends StatelessWidget {
  const AltayoAvatar({
    super.key,
    this.imageProvider,
    this.initials,
    this.icon,
    this.size = AltayoAvatarSize.medium,
    this.semanticLabel,
  });

  final ImageProvider? imageProvider;
  final String? initials;
  final Widget? icon;
  final AltayoAvatarSize size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final dimension = switch (size) {
      AltayoAvatarSize.small => AltayoSpacing.avatarSm,
      AltayoAvatarSize.medium => AltayoSpacing.avatarMd,
      AltayoAvatarSize.large => AltayoSpacing.avatarLg,
    };

    final textStyle = switch (size) {
      AltayoAvatarSize.small => context.textStyles.labelMedium,
      AltayoAvatarSize.medium => context.textStyles.titleMedium,
      AltayoAvatarSize.large => context.textStyles.titleLarge,
    };

    return Semantics(
      image: imageProvider != null,
      label: semanticLabel ?? initials ?? 'Avatar',
      child: CircleAvatar(
        radius: dimension / 2,
        backgroundColor: context.colors.primaryContainer,
        foregroundColor: context.colors.onPrimaryContainer,
        backgroundImage: imageProvider,
        child: imageProvider == null
            ? icon ??
                  Text(
                    _normalizedInitials,
                    style: textStyle?.copyWith(
                      color: context.colors.onPrimaryContainer,
                    ),
                  )
            : null,
      ),
    );
  }

  String get _normalizedInitials {
    final value = initials?.trim();
    if (value == null || value.isEmpty) {
      return '?';
    }
    return value.characters.take(2).toString().toUpperCase();
  }
}
