import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class AnimatedSplashScreen extends StatelessWidget {
  const AnimatedSplashScreen({
    super.key,
    this.logoSize = 240,
    this.exiting = false,
  });

  final double logoSize;
  final bool exiting;

  @override
  Widget build(BuildContext context) {
    final size = math.min(
      logoSize,
      MediaQuery.sizeOf(context).shortestSide * .68,
    );
    return ColoredBox(
      color: _RevealPainter.background,
      child: Center(
        child: Image.asset(
          'assets/images/app_logo.png',
          width: size,
          height: size,
          filterQuality: FilterQuality.high,
          gaplessPlayback: true,
          frameBuilder: (context, child, frame, _) {
            // Start the reveal only after the PNG has decoded.
            if (exiting ||
                frame == null ||
                MediaQuery.disableAnimationsOf(context)) {
              return child;
            }
            return _LogoReveal(child: child);
          },
        ),
      ),
    );
  }
}

class _LogoReveal extends StatefulWidget {
  const _LogoReveal({required this.child});

  final Widget child;

  @override
  State<_LogoReveal> createState() => _LogoRevealState();
}

class _LogoRevealState extends State<_LogoReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 580),
  );
  late final Timer _delay;

  @override
  void initState() {
    super.initState();
    // Count only time spent looking at the decoded logo. Leaving the splash
    // disposes this widget, including the timer, as soon as the app is ready.
    _delay = Timer(const Duration(milliseconds: 350), () {
      _progress.forward();
    });
  }

  @override
  void dispose() {
    _delay.cancel();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _RevealPainter(_progress),
    child: widget.child,
  );
}

class _RevealPainter extends CustomPainter {
  _RevealPainter(this.progress) : super(repaint: progress);

  static const background = Color(0xFF000120);
  final Animation<double> progress;

  // Separate the AIx ribbon from the play outline in the preview's 480-unit grid.
  static const _bounds = Rect.fromLTWH(0, 0, 480, 480);
  static final _letters = Path()
    ..moveTo(109, 284)
    ..lineTo(124, 228)
    ..lineTo(180, 157)
    ..lineTo(274, 163)
    ..lineTo(274, 196)
    ..lineTo(338, 196)
    ..lineTo(377, 201)
    ..lineTo(345, 243)
    ..lineTo(369, 276)
    ..quadraticBezierTo(342, 290, 320, 261)
    ..quadraticBezierTo(230, 332, 135, 327)
    ..lineTo(166, 305)
    ..lineTo(230, 284)
    ..close();
  static final _rim = Path()
    ..fillType = PathFillType.evenOdd
    ..addRect(_bounds)
    ..addPath(_letters, Offset.zero);

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    if (t <= 0 || t >= 1) return;
    // Ease into a subtle sweep without blanking an already visible logo.
    final depth =
        .42 * const Interval(0, .2, curve: Curves.easeInOut).transform(t);
    canvas.save();
    canvas.scale(size.width / 480, size.height / 480);
    // Sweep clockwise from the left edge. Only the original logo supplies color.
    if (t < .84) {
      final head = 1 - math.pow(1 - t / .84, 1.6).toDouble();
      final shade = background.withValues(
        alpha: depth * (1 - const Interval(.59, .84).transform(t)),
      );
      final gradient = SweepGradient(
        transform: const GradientRotation(math.pi - .075),
        colors: [Colors.transparent, Colors.transparent, shade, shade],
        stops: [0, math.max(0, head - .045), head, 1],
      );
      canvas.drawPath(_rim, Paint()..shader = gradient.createShader(_bounds));
    }
    final text = const Interval(
      .42,
      .94,
      curve: Curves.easeOutCubic,
    ).transform(t);
    canvas.drawPath(
      _letters,
      Paint()..color = background.withValues(alpha: depth * (1 - text)),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RevealPainter oldDelegate) =>
      progress != oldDelegate.progress;
}
