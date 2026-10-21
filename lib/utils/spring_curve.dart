// ────────────────────────────────────────────────────────────────
// SpringCurve
// A spring's motion as a Curve, for Flutter's implicit animations that only
// take a duration and a curve (AnimatedSize and the like). It runs the spring
// from 0 to 1 and ends when the spring has settled, which is its `duration`;
// pass both to the animation. An underdamped spring goes past 1 on the way, so
// the animated value overshoots a little. Unlike a controller driven by a
// spring (see SpringAnimationController), a curve cannot carry the speed of a
// move it interrupts.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/animation.dart';
import 'package:flutter/physics.dart';

import 'package:foxora/core/constants/spring_constants.dart';

class SpringCurve extends Curve {
  SpringCurve(SpringDescription spring)
    : _simulation = SpringSimulation(spring, 0, 1, 0) {
    // Step until the spring is at rest on 1.
    var time = 0.0;
    while (!_simulation.isDone(time) && time < _longestSeconds) {
      time += _step;
    }
    _seconds = time;
  }

  // The same motion as SpringConstants.spatialDefault, shared by everything
  // that resizes with it.
  static final SpringCurve spatialDefault = SpringCurve(
    SpringConstants.spatialDefault,
  );

  static const double _step = 1 / 240;
  static const double _longestSeconds = 3;

  final SpringSimulation _simulation;
  late final double _seconds;

  // How long the spring takes to settle.
  Duration get duration => Duration(
    microseconds: (_seconds * Duration.microsecondsPerSecond).round(),
  );

  @override
  double transformInternal(double t) => _simulation.x(t * _seconds);
}
