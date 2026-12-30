import 'package:flutter/material.dart';

import '../../../core/providers/app_providers.dart';
import '../../../core/ui/custom_icon_storage.dart';

/// Soft, refined favorite icon supporting multiple built-in vector styles
/// and user-imported custom images.
class FavoriteIconWidget extends StatelessWidget {
  const FavoriteIconWidget({
    super.key,
    required this.style,
    required this.isFavorite,
    this.customPath,
    this.size = 26,
    this.unfavoritedColor,
  });

  final FavoriteIconStyle style;
  final bool isFavorite;
  final String? customPath;
  final double size;
  final Color? unfavoritedColor;

  @override
  Widget build(BuildContext context) {
    if (style == FavoriteIconStyle.custom &&
        customPath != null &&
        customPath!.isNotEmpty) {
      return AnimatedScale(
        scale: isFavorite ? 1.08 : 1.0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutBack,
        child: Container(
          decoration: isFavorite
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(size * 0.28),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.45),
                      blurRadius: 10,
                    ),
                  ],
                )
              : null,
          child: buildCustomFavoriteIconImage(
            customPath!,
            size: size,
            isFavorite: isFavorite,
          ),
        ),
      );
    }

    final (iconData, activeColor) = switch (style) {
      FavoriteIconStyle.star => (
          isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
          const Color(0xFFFFCA5C),
        ),
      FavoriteIconStyle.heart => (
          isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded,
          const Color(0xFFFF6B95),
        ),
      FavoriteIconStyle.bookmark => (
          isFavorite ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
          Theme.of(context).colorScheme.primary,
        ),
      FavoriteIconStyle.diamond => (
          isFavorite ? Icons.diamond_rounded : Icons.diamond_outlined,
          const Color(0xFF7AD7FF),
        ),
      FavoriteIconStyle.sparkle || FavoriteIconStyle.custom => (
          isFavorite ? Icons.auto_awesome_rounded : Icons.auto_awesome_outlined,
          const Color(0xFFFFD479),
        ),
      FavoriteIconStyle.hidden => (
          Icons.visibility_off_outlined,
          Colors.white.withValues(alpha: 0.78),
        ),
    };

    final inactiveColor =
        unfavoritedColor ?? Colors.white.withValues(alpha: 0.78);

    return AnimatedScale(
      scale: isFavorite ? 1.1 : 1.0,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutBack,
      child: Icon(
        iconData,
        size: size,
        color: isFavorite ? activeColor : inactiveColor,
        shadows: [
          Shadow(
            blurRadius: isFavorite ? 10 : 6,
            color: isFavorite
                ? activeColor.withValues(alpha: 0.42)
                : Colors.black.withValues(alpha: 0.45),
          ),
        ],
      ),
    );
  }
}
