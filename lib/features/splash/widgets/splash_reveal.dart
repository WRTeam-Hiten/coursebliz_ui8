// ────────────────────────────────────────────────────────────────
// SplashReveal
// The splash opening into the next screen: a circle in that screen's color
// grows out of the middle of the fox (the [link] target) until it covers the
// splash (see splash_motion.dart).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:foxora/features/splash/widgets/splash_motion.dart';

class SplashReveal extends StatelessWidget {
  const SplashReveal({
    required this.link,
    required this.frame,
    required this.color,
    super.key,
  });

  // Linked to the widget the circle grows from, which it is centered on.
  final LayerLink link;
  final ValueListenable<SplashFrame> frame;
  final Color color;

  @override
  Widget build(BuildContext context) {
    // The circle is big enough to cover the screen from wherever on it the
    // fox is: the screen's diagonal.
    final reach = MediaQuery.sizeOf(context).bottomRight(Offset.zero).distance;
    return IgnorePointer(
      child: CompositedTransformFollower(
        link: link,
        showWhenUnlinked: false,
        targetAnchor: Alignment.center,
        followerAnchor: Alignment.center,
        child: CustomPaint(
          painter: _RevealPainter(frame: frame, color: color, reach: reach),
        ),
      ),
    );
  }
}

class _RevealPainter extends CustomPainter {
  _RevealPainter({
    required this.frame,
    required this.color,
    required this.reach,
  }) : super(repaint: frame);

  final ValueListenable<SplashFrame> frame;
  final Color color;
  final double reach;

  // The painter has no size, so its origin is the middle of the fox.
  @override
  void paint(Canvas canvas, Size size) {
    final radius = frame.value.reveal * reach;
    if (radius <= 0) return;
    canvas.drawCircle(Offset.zero, radius, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_RevealPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.reach != reach ||
      oldDelegate.frame != frame;
}
