import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Minimal, calm buffering indicator featuring three soft glowing dots
/// rising and fading in a gentle wave (no triangle, no fast spinner),
/// and an optional faint speed caption below.
class BufferingLogoIndicator extends StatefulWidget {
  const BufferingLogoIndicator({
    super.key,
    this.speedBytesPerSec = 0,
    this.showSpeed = false,
    this.size = 56,
    this.showDelay = const Duration(milliseconds: 180),
    this.fadeDuration = const Duration(milliseconds: 220),
  });

  final int speedBytesPerSec;
  final bool showSpeed;
  final double size;
  final Duration showDelay;
  final Duration fadeDuration;

  static String formatSpeed(int bps) {
    if (bps >= 1024 * 1024) {
      return '${(bps / (1024 * 1024)).toStringAsFixed(1)} MB/s';
    }
    if (bps >= 1024) {
      return '${(bps / 1024).toStringAsFixed(0)} KB/s';
    }
    return '$bps B/s';
  }

  @override
  State<BufferingLogoIndicator> createState() => _BufferingLogoIndicatorState();
}

class _BufferingLogoIndicatorState extends State<BufferingLogoIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _delayTimer;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    if (widget.showDelay <= Duration.zero) {
      _visible = true;
      _controller.repeat();
    } else {
      _delayTimer = Timer(widget.showDelay, () {
        if (!mounted) return;
        setState(() => _visible = true);
        _controller.repeat();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final speedText = widget.showSpeed && widget.speedBytesPerSec > 0
        ? BufferingLogoIndicator.formatSpeed(widget.speedBytesPerSec)
        : null;

    return AnimatedOpacity(
      opacity: _visible ? 1.0 : 0.0,
      duration: widget.fadeDuration,
      curve: Curves.easeOutCubic,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RepaintBoundary(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                return CustomPaint(
                  size: Size(widget.size, widget.size * 0.46),
                  painter: _WaveDotsPainter(progress: _controller.value),
                );
              },
            ),
          ),
          if (speedText != null) ...[
            const SizedBox(height: 6),
            Text(
              speedText,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.45),
                fontSize: 10.5,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.2,
                fontFeatures: const [FontFeature.tabularFigures()],
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.55),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WaveDotsPainter extends CustomPainter {
  const _WaveDotsPainter({required this.progress});

  final double progress;

  static const List<Color> _dotColors = [
    Color(0xFF64D2FF), // cyan
    Color(0xFF818CF8), // indigo
    Color(0xFFC084FC), // violet
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final baseY = size.height * 0.56;
    final spacing = size.width * 0.30;
    final centerX = size.width / 2;
    final baseRadius = size.shortestSide * 0.165;
    final maxLift = size.height * 0.24;

    for (var i = 0; i < 3; i++) {
      // Stagger each dot smoothly along the wave cycle.
      final phase = (progress - i * 0.16) * 2 * math.pi;
      final wave = 0.5 - 0.5 * math.cos(phase); // 0..1 smooth easing
      final cx = centerX + (i - 1) * spacing;
      final cy = baseY - maxLift * wave;
      final radius = baseRadius * (0.86 + 0.22 * wave);
      final alpha = 0.42 + 0.53 * wave;
      final color = _dotColors[i];

      // Subtle dark halo for visibility on bright video frames.
      final shadowPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.26 * alpha)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawCircle(Offset(cx, cy + 1.0), radius * 1.15, shadowPaint);

      // Soft colored glow behind the active peak dot.
      if (wave > 0.2) {
        final glowPaint = Paint()
          ..color = color.withValues(alpha: 0.24 * wave)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
        canvas.drawCircle(Offset(cx, cy), radius * 1.65, glowPaint);
      }

      // Crisp luminous dot.
      final dotPaint = Paint()
        ..color = (Color.lerp(color, Colors.white, 0.35 * wave) ?? color)
            .withValues(alpha: alpha);
      canvas.drawCircle(Offset(cx, cy), radius, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveDotsPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
