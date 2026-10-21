// ────────────────────────────────────────────────────────────────
// SplashBeam
// A soft, slanted beam of light that sweeps across the whole screen once (see
// splash_motion.dart), starting from the start edge and, in a right-to-left
// language, leaning and travelling the other way.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:foxora/features/splash/constants/splash_constants.dart';
import 'package:foxora/features/splash/widgets/splash_motion.dart';

class SplashBeam extends StatelessWidget {
  const SplashBeam({required this.frame, required this.color, super.key});

  final ValueListenable<SplashFrame> frame;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _BeamPainter(
          frame: frame,
          color: color,
          direction: Directionality.of(context),
        ),
      ),
    );
  }
}

class _BeamPainter extends CustomPainter {
  _BeamPainter({
    required this.frame,
    required this.color,
    required this.direction,
  }) : super(repaint: frame);

  final ValueListenable<SplashFrame> frame;
  final Color color;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final sweep = frame.value.beam;
    // Before it starts and after it has gone it is out of sight.
    if (sweep <= 0 || sweep >= 1) return;

    final side = direction == TextDirection.rtl ? -1.0 : 1.0;
    const tilt = SplashConstants.beamTilt;
    // The screen's half width measured across the beam, so it starts and ends
    // clear of the screen however it is tilted.
    final reach =
        (size.width * math.cos(tilt) + size.height * math.sin(tilt)) / 2 +
        SplashConstants.beamWidth / 2;
    final across = (2 * sweep - 1) * reach;

    final beam = Rect.fromCenter(
      center: Offset(across, 0),
      width: SplashConstants.beamWidth,
      height: size.longestSide * 2,
    );

    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..rotate(side * tilt)
      // Mirrored, the beam travels the other way.
      ..scale(side, 1)
      ..drawRect(
        beam,
        Paint()
          ..shader = ui.Gradient.linear(
            beam.centerLeft,
            beam.centerRight,
            [
              color.withValues(alpha: 0),
              color.withValues(alpha: SplashConstants.beamAlpha),
              color.withValues(alpha: 0),
            ],
            const [0, 0.5, 1],
          ),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_BeamPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.direction != direction ||
      oldDelegate.frame != frame;
}
