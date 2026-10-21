// ────────────────────────────────────────────────────────────────
// SplashMotion
// The splash screen's opening sequence, as the value of every moving piece at
// one moment (a SplashFrame):
//
//   0.0-0.4  a soft glow breathes behind the centre
//   0.3-1.2  the fox traces its outline, then liquid fills it
//   1.2-1.6  it lands with a squash and settles, its tail flicking
//   1.4-2.2  the title drops in letter by letter
//   2.0-2.5  a light beam sweeps across and the footer rises
//   2.6-3.0  a circle in the next screen's color opens from the fox
//
// Pure maths, no widgets: `SplashMotion.at(seconds)` is the frame that long
// after the sequence began, and `SplashMotion.rest` is everything in place
// before the circle opens, which is what a phone set to reduce motion shows.
// Every number is in SplashConstants.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/animation.dart';
import 'package:flutter/physics.dart';
import 'package:foxora/features/splash/constants/splash_constants.dart';
import 'package:foxora/utils/drop_bounce.dart';

class SplashFrame {
  const SplashFrame._({
    required this.seconds,
    required this.glowOpacity,
    required this.glowScale,
    required this.outline,
    required this.outlineOpacity,
    required this.fill,
    required this.fillPhase,
    required this.markScaleX,
    required this.markScaleY,
    required this.tailAngle,
    required this.beam,
    required this.footer,
    required this.reveal,
  });

  // How long after the sequence began this frame is.
  final double seconds;

  // The glow behind the fox: how strong it is, and its size (1 is full).
  final double glowOpacity;
  final double glowScale;

  // How much of each of the fox's five outlines is traced (0 to 1), and how
  // visible they are as they give way to the fill.
  final List<double> outline;
  final double outlineOpacity;

  // How far the liquid has risen in the fox (0 empty, 1 full), and where in its
  // wave the surface is.
  final double fill;
  final double fillPhase;

  // The fox's squash, from its feet, and the angle of its tail in radians.
  final double markScaleX;
  final double markScaleY;
  final double tailAngle;

  // How far the beam is across the screen (0 and 1 are both out of sight), how
  // far the footer has risen in (0 to 1), and how far the next screen's circle
  // has grown (0 to 1, full is the whole screen).
  final double beam;
  final double footer;
  final double reveal;

  // The letter at [index] of the title: where it is and how it is squashed.
  DropBounceFrame letter(int index) => SplashConstants.titleDrop.at(
    seconds - SplashConstants.titleAt - SplashConstants.titleStagger * index,
  );

  // Whether a title of [letters] letters has every one of them in place.
  bool titleSettled(int letters) =>
      seconds >=
      SplashConstants.titleAt +
          SplashConstants.titleStagger * (letters - 1) +
          SplashConstants.titleDrop.seconds;
}

class SplashMotion {
  SplashMotion._();

  // The landing's spring, from 0 (crouched) to 1 (upright), swinging past 1.
  static final SpringSimulation _land = SpringSimulation(
    SplashConstants.landSpring,
    0,
    1,
    0,
  );

  static final SplashFrame rest = at(SplashConstants.restAt);

  static double _progress(double seconds, SplashSpan span) =>
      ((seconds - span.start) / (span.end - span.start)).clamp(0.0, 1.0);

  static SplashFrame at(double seconds) {
    final glow = Curves.easeOutCubic.transform(
      _progress(seconds, SplashConstants.glowRise),
    );
    final breath =
        SplashConstants.glowBreathBase +
        SplashConstants.glowBreathDepth *
            math.sin(seconds * SplashConstants.glowBreathSpeed);

    final outline = [
      for (final start in SplashConstants.outlineStarts)
        Curves.easeOutCubic.transform(
          ((seconds - start) / SplashConstants.outlineSeconds).clamp(0.0, 1.0),
        ),
    ];

    // The fox crouches, then springs back from the crouch at the landing.
    final sinceLand = seconds - SplashConstants.landAt;
    final crouch = sinceLand > 0
        ? 1 - _land.x(sinceLand)
        : Curves.easeOutCubic.transform(
            _progress(seconds, SplashConstants.crouch),
          );

    final sinceTail = seconds - SplashConstants.tailAt;
    final tail = sinceTail > 0
        ? SplashConstants.tailSwing *
              math.exp(-SplashConstants.tailDecay * sinceTail) *
              math.sin(2 * math.pi * SplashConstants.tailHertz * sinceTail)
        : 0.0;

    return SplashFrame._(
      seconds: seconds,
      glowOpacity: glow * breath,
      glowScale:
          SplashConstants.glowStartScale +
          (1 - SplashConstants.glowStartScale) * glow,
      outline: outline,
      outlineOpacity: 1 - _progress(seconds, SplashConstants.outlineFade),
      fill: Curves.easeInOutCubic.transform(
        _progress(seconds, SplashConstants.fill),
      ),
      fillPhase: seconds * SplashConstants.fillWaveSpeed,
      markScaleX: 1 + SplashConstants.crouchWiden * crouch,
      markScaleY: 1 - SplashConstants.crouchShrink * crouch,
      tailAngle: tail,
      beam: Curves.easeInOutCubic.transform(
        _progress(seconds, SplashConstants.beamSweep),
      ),
      footer: Curves.easeOutCubic.transform(
        _progress(seconds, SplashConstants.footerRise),
      ),
      reveal: Curves.easeInCubic.transform(
        _progress(seconds, SplashConstants.reveal),
      ),
    );
  }
}
