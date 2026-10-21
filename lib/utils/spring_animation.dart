// ────────────────────────────────────────────────────────────────
// SpringAnimationController
// Runs an AnimationController's value on a spring (see SpringConstants).
// Use an `AnimationController.unbounded` for a value that may overshoot its
// target: a bounded one clamps it to 0..1.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/animation.dart';
import 'package:flutter/physics.dart';

extension SpringAnimationController on AnimationController {
  /// Moves the value to [target] on [spring]. It starts from where the value
  /// is and at the speed it already has, so a move interrupted halfway carries
  /// on instead of restarting. [from] and [velocity] start it somewhere else:
  /// a pop that begins small and is kicked on its way.
  TickerFuture springTo(
    double target,
    SpringDescription spring, {
    double? from,
    double? velocity,
  }) {
    return animateWith(
      SpringSimulation(
        spring,
        from ?? value,
        target,
        velocity ?? this.velocity,
      ),
    );
  }
}
