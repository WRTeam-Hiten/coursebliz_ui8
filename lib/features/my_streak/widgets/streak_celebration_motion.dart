// ────────────────────────────────────────────────────────────────
// StreakCelebrationMotion
// The streak celebration's choreography, as the value of every moving piece at
// one moment: the flame pops in turning upright, its title fades in rising,
// the count ticks over from the day before and bumps, the week card rises, its
// seven days pop in one after another (the checked ones filling with the brand
// color), and the button rises last. Each piece is its own spring set off at
// its own time (see MyStreakConstants); the stage below runs the clock.
//
// `StreakCelebrationMotion.resting` is every piece at rest, which is also what
// a phone set to reduce motion shows from the start.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/physics.dart';
import 'package:flutter/widgets.dart';

import '../../../core/constants/spring_constants.dart';
import '../constants/my_streak_constants.dart';

class StreakCelebrationMotion {
  const StreakCelebrationMotion._({
    required this.flame,
    required this.titleFade,
    required this.titleRise,
    required this.count,
    required this.bump,
    required this.weekFade,
    required this.weekRise,
    required this.dayPop,
    required this.dayFill,
    required this.buttonFade,
    required this.buttonRise,
  });

  // How far the flame has popped in (0 to 1, a little over while it settles):
  // its size, and how upright it is.
  final double flame;
  final double titleFade;
  // How many pixels the title still has to rise.
  final double titleRise;
  // The count rolling from the day before (0) to today (1).
  final double count;
  // The count's size, kicked up from 1 as it arrives.
  final double bump;
  final double weekFade;
  final double weekRise;
  // One per day of the week: its size, and how filled it is.
  final List<double> dayPop;
  final List<double> dayFill;
  final double buttonFade;
  final double buttonRise;

  // Every piece in its place. [kept] is whether each day of the week was kept.
  factory StreakCelebrationMotion.resting(List<bool> kept) =>
      StreakCelebrationMotion.at(const Duration(days: 1), kept);

  // The pieces [elapsed] after the celebration began. [kept] is whether each
  // day of the week was kept.
  factory StreakCelebrationMotion.at(Duration elapsed, List<bool> kept) {
    final ms = elapsed.inMicroseconds / Duration.microsecondsPerMillisecond;
    final today = kept.lastIndexOf(true);

    return StreakCelebrationMotion._(
      flame: _run(
        ms,
        MyStreakConstants.celebrationFlameAt,
        SpringConstants.celebration,
        from: 0,
        to: 1,
        velocity: MyStreakConstants.celebrationFlameKick,
      ),
      titleFade: _run(
        ms,
        MyStreakConstants.celebrationTitleAt,
        SpringConstants.effectsDefault,
        from: 0,
        to: 1,
      ),
      titleRise: _run(
        ms,
        MyStreakConstants.celebrationTitleAt,
        SpringConstants.spatialDefault,
        from: MyStreakConstants.celebrationTitleRise,
        to: 0,
      ),
      count: _run(
        ms,
        MyStreakConstants.celebrationCountAt,
        SpringConstants.spatialDefault,
        from: 0,
        to: 1,
      ),
      bump: _run(
        ms,
        MyStreakConstants.celebrationCountAt,
        SpringConstants.celebration,
        from: 1,
        to: 1,
        velocity: MyStreakConstants.celebrationCountKick,
      ),
      weekFade: _run(
        ms,
        MyStreakConstants.celebrationWeekAt,
        SpringConstants.effectsDefault,
        from: 0,
        to: 1,
      ),
      weekRise: _run(
        ms,
        MyStreakConstants.celebrationWeekAt,
        SpringConstants.spatialDefault,
        from: MyStreakConstants.celebrationWeekRise,
        to: 0,
      ),
      dayPop: [
        for (final (index, _) in kept.indexed)
          _run(
            ms,
            _dayAt(index),
            SpringConstants.celebration,
            from: MyStreakConstants.celebrationDayStartScale,
            to: 1,
            velocity: index == today
                ? MyStreakConstants.celebrationTodayKick
                : MyStreakConstants.celebrationDayKick,
          ),
      ],
      dayFill: [
        for (final (index, isKept) in kept.indexed)
          isKept
              ? _run(
                  ms,
                  _dayAt(index),
                  SpringConstants.effectsDefault,
                  from: 0,
                  to: 1,
                )
              : 0,
      ],
      buttonFade: _run(
        ms,
        MyStreakConstants.celebrationButtonAt,
        SpringConstants.effectsDefault,
        from: 0,
        to: 1,
      ),
      buttonRise: _run(
        ms,
        MyStreakConstants.celebrationButtonAt,
        SpringConstants.spatialDefault,
        from: MyStreakConstants.celebrationButtonRise,
        to: 0,
      ),
    );
  }

  static int _dayAt(int index) =>
      MyStreakConstants.celebrationDaysAt +
      index * MyStreakConstants.celebrationDayStagger;

  // A spring set off at [startMs], [ms] into the celebration: [from] until
  // then.
  static double _run(
    double ms,
    int startMs,
    SpringDescription spring, {
    required double from,
    required double to,
    double velocity = 0,
  }) {
    final seconds = (ms - startMs) / Duration.millisecondsPerSecond;
    if (seconds <= 0) return from;

    return SpringSimulation(spring, from, to, velocity).x(seconds);
  }
}

// Runs the celebration's clock and hands every frame's pieces to [builder]. It
// waits for the page to have slid in before it starts, and a phone set to
// reduce motion gets everything in place from the first frame.
class StreakCelebrationStage extends StatefulWidget {
  const StreakCelebrationStage({
    super.key,
    required this.kept,
    required this.builder,
  });

  // Whether each day of the week was kept.
  final List<bool> kept;
  final Widget Function(BuildContext context, StreakCelebrationMotion motion)
  builder;

  @override
  State<StreakCelebrationStage> createState() => _StreakCelebrationStageState();
}

class _StreakCelebrationStageState extends State<StreakCelebrationStage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: MyStreakConstants.celebrationDuration,
  );
  Animation<double>? _route;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Starts once, when the page is first built; the checks read the inherited
    // MediaQuery and route, which initState cannot.
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _clock.value = 1;
      return;
    }

    final route = ModalRoute.of(context)?.animation;
    if (route == null ||
        route.value >= MyStreakConstants.celebrationStartAfterRoute) {
      _clock.forward();
    } else {
      _route = route..addListener(_onRoute);
    }
  }

  void _onRoute() {
    final route = _route;
    if (route == null ||
        route.value < MyStreakConstants.celebrationStartAfterRoute) {
      return;
    }
    route.removeListener(_onRoute);
    _route = null;
    if (mounted) _clock.forward();
  }

  @override
  void dispose() {
    _route?.removeListener(_onRoute);
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _clock,
      builder: (context, _) {
        final motion = _clock.isCompleted
            ? StreakCelebrationMotion.resting(widget.kept)
            : StreakCelebrationMotion.at(
                MyStreakConstants.celebrationDuration * _clock.value,
                widget.kept,
              );

        return widget.builder(context, motion);
      },
    );
  }
}
