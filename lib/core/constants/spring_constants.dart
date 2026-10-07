// ────────────────────────────────────────────────────────────────
// Spring constants
// The Material 3 Expressive motion springs. A spring replaces a duration and a
// curve with physics (a stiffness and a damping ratio), so a move starts fast,
// can overshoot a little and settles, and one that is interrupted carries on
// from the speed it already had.
//
// Spatial springs drive position, size, rotation and shape, and may overshoot.
// Effects springs drive color and opacity and never do (damping ratio 1).
// Each comes in fast (small things: buttons, icons), default (cards, sheets)
// and slow (whole screens). Run one with `AnimationController.springTo`
// (commons/utils/spring_animation.dart).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/physics.dart';

class SpringConstants {
  SpringConstants._();

  // The mass is 1 for every token, so the stiffness alone sets the pace.
  static SpringDescription _spring(double stiffness, double dampingRatio) =>
      SpringDescription.withDampingRatio(
        mass: 1,
        stiffness: stiffness,
        ratio: dampingRatio,
      );

  // ── Spatial ──
  static final SpringDescription spatialFast = _spring(800, 0.6);
  static final SpringDescription spatialDefault = _spring(380, 0.8);
  static final SpringDescription spatialSlow = _spring(200, 0.8);

  // ── Effects ──
  static final SpringDescription effectsFast = _spring(3800, 1);
  static final SpringDescription effectsDefault = _spring(1600, 1);
  static final SpringDescription effectsSlow = _spring(800, 1);

  // A livelier spatial spring for the moments that are allowed to bounce: a
  // favorite, a rating, a streak. It overshoots by about a quarter.
  static final SpringDescription celebration = _spring(600, 0.38);
}
