// ────────────────────────────────────────────────────────────────
// StreakCelebrationStage
// Runs the streak celebration's clock and hands every frame's pieces
// (StreakCelebrationMotion) to [builder]. It waits for the page to have slid
// in before it starts, and a phone set to reduce motion gets everything in
// place from the first frame.
// Local state: the clock and the route animation it waits on.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/widgets/streak_celebration_motion.dart';

class StreakCelebrationStage extends StatefulWidget {
  const StreakCelebrationStage({
    required this.kept,
    required this.builder,
    super.key,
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
