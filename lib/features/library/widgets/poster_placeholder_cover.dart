import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import '../../../core/models/media_item.dart';
import '../../../core/sources/media_source.dart';
import '../../../core/theme/app_themes.dart';

/// Theme-adaptive "cinema poster" placeholder cover shown when a video has no
/// extracted thumbnail yet (e.g., uncached SMB network videos).
class PosterPlaceholderCover extends StatelessWidget {
  const PosterPlaceholderCover({
    super.key,
    required this.item,
  });

  final MediaItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = AppThemeTokens.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    // Deterministic subtle hue offset (-16°..+16°) so cards have editorial variety.
    final hash = item.id.hashCode;
    final hueShift = ((hash % 33) - 16).toDouble();
    final hsl = HSLColor.fromColor(primary);
    final shiftedAccent = hsl
        .withHue((hsl.hue + hueShift) % 360)
        .withSaturation((hsl.saturation * 0.72).clamp(0.18, 0.75))
        .toColor();

    final baseTop = Color.lerp(
      tokens.cardBackground,
      shiftedAccent,
      isDark ? 0.30 : 0.24,
    )!;
    final baseMid = Color.lerp(
      isDark ? const Color(0xFF0E1116) : const Color(0xFFE7ECF2),
      primary,
      isDark ? 0.16 : 0.14,
    )!;
    final baseBottom = Color.lerp(
      tokens.cardBackground,
      shiftedAccent,
      isDark ? 0.14 : 0.10,
    )!;

    final cleanedPath = Uri.tryParse(item.relativePath)?.path ??
        item.relativePath.split('?').first.split('#').first;
    final rawExt = p.extension(cleanedPath).toLowerCase();
    final formatLabel = kSupportedVideoExtensions.contains(rawExt)
        ? rawExt.replaceFirst('.', '').toUpperCase()
        : 'VIDEO';
    final glowAlign = Alignment(
      ((hash & 0xF) / 15.0) * 1.4 - 0.7,
      (((hash >> 4) & 0xF) / 15.0) * 1.2 - 0.7,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [baseTop, baseMid, baseBottom],
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Soft ambient radial glow aligned uniquely per item
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: glowAlign,
                radius: 0.95,
                colors: [
                  shiftedAccent.withValues(alpha: isDark ? 0.28 : 0.32),
                  shiftedAccent.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
          // Centered frosted play emblem
          Center(
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isDark ? Colors.white : primary).withValues(
                  alpha: isDark ? 0.14 : 0.16,
                ),
                border: Border.all(
                  color: (isDark ? Colors.white : primary).withValues(
                    alpha: isDark ? 0.28 : 0.34,
                  ),
                  width: 1.0,
                ),
                boxShadow: [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.18),
                    blurRadius: 16,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                size: 28,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.90)
                    : primary.withValues(alpha: 0.92),
              ),
            ),
          ),
          // Subtle format pill at bottom-left
          Positioned(
            left: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: (isDark ? Colors.black : Colors.white).withValues(
                  alpha: isDark ? 0.36 : 0.65,
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(
                formatLabel,
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
