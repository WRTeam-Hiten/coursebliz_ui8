// ────────────────────────────────────────────────────────────────
// DropBounce
// The motion of something dropped onto a surface: it falls from a height,
// lands, bounces up a little, lands again, bounces up less, and is set in
// place. It lands on its resting spot and never sinks below it, and it is
// squashed a little by each landing (the harder the landing, the more). It also
// fades in over its first moments, so it is not seen sitting at rest before its
// fall.
//
// Pure physics, no widgets: `at(seconds)` gives where it is, how it is
// squashed and how visible it is that long after the drop began, and `duration`
// is when it is at rest. Distances are in logical pixels, positive down, and
// the offset is how far it is from rest (so negative while it is above).
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

typedef DropBounceFrame = ({
  double dy,
  double scaleX,
  double scaleY,
  double opacity,
});

class DropBounce {
  DropBounce({
    required this.fall,
    required this.bounces,
    required this.gravity,
    required this.squash,
    required this.squashWiden,
    required this.squashSeconds,
    required this.fadeSeconds,
  }) : assert(
         squash.length == bounces.length + 1,
         'squash needs one entry per bounce plus the landing',
       ),
       _fallSeconds = math.sqrt(2 * fall / gravity),
       _legSeconds = [
         for (final height in bounces) 2 * math.sqrt(2 * height / gravity),
       ];

  // How high it starts above its resting spot.
  final double fall;

  // How high each bounce goes, the first being the biggest.
  final List<double> bounces;

  // How fast it speeds up, in pixels per second squared. More is a sharper,
  // shorter drop.
  final double gravity;

  // How much each landing squashes it (1 would flatten it): the first landing,
  // then one for each bounce. It is also made wider by `squashWiden` of that.
  final List<double> squash;
  final double squashWiden;

  // How long a squash lasts, and how long the fade in takes.
  final double squashSeconds;
  final double fadeSeconds;

  final double _fallSeconds;
  final List<double> _legSeconds;

  // The moment of each landing: after the fall, then after each bounce.
  late final List<double> _landings = _landingTimes();

  List<double> _landingTimes() {
    final times = [_fallSeconds];
    for (final leg in _legSeconds) {
      times.add(times.last + leg);
    }
    return times;
  }

  // How long until it is at rest and still: the last landing and its squash.
  double get seconds => _landings.last + squashSeconds;

  Duration get duration => Duration(
    microseconds: (seconds * Duration.microsecondsPerSecond).round(),
  );

  DropBounceFrame at(double elapsed) {
    final opacity = (elapsed / fadeSeconds).clamp(0.0, 1.0);

    // Still falling.
    if (elapsed < _fallSeconds) {
      return (
        dy: -fall + 0.5 * gravity * elapsed * elapsed,
        scaleX: 1,
        scaleY: 1,
        opacity: opacity,
      );
    }

    // Up and back down in the bounce it is in, if any: a parabola that is
    // `bounces[i]` high halfway through.
    var dy = 0.0;
    for (var i = 0; i < _legSeconds.length; i++) {
      final since = elapsed - _landings[i];
      if (since >= 0 && since < _legSeconds[i]) {
        dy = -0.5 * gravity * since * (_legSeconds[i] - since);
      }
    }

    // Squashed by the latest landing, back to full over `squashSeconds`.
    var landing = 0;
    for (var i = 0; i < _landings.length; i++) {
      if (elapsed >= _landings[i]) landing = i;
    }
    final sinceLanding = elapsed - _landings[landing];
    final squashed = sinceLanding < squashSeconds
        ? squash[landing] * math.sin(math.pi * sinceLanding / squashSeconds)
        : 0.0;

    return (
      dy: dy,
      scaleX: 1 + squashed * squashWiden,
      scaleY: 1 - squashed,
      opacity: opacity,
    );
  }
}
