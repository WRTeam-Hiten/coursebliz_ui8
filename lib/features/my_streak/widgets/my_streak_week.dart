// ────────────────────────────────────────────────────────────────
// MyStreakWeek
// The week of the streak: seven days spread edge to edge as Figma's
// space-between row, each a round check (brand-filled once kept, grey if not)
// over its day name. Shared by the summary card (labels 6 under the circles)
// and the streak celebration's white card (4). Given a `motion` (the
// celebration's), each day pops in on its turn and a kept one fills with the
// brand color. Made `selectable` (the celebration's), a tap on a day checks or
// unchecks it, popping it on a spring as the favorite heart does.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/spring_animation.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/spring_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';
import '../models/streak_day.dart';
import 'streak_celebration_motion.dart';

// Each day takes its own width while it fits and no more than its seventh of
// the row, so a longer label (Urdu, large text) scales down instead of
// overflowing.
class MyStreakWeek extends StatefulWidget {
  const MyStreakWeek({
    super.key,
    required this.days,
    required this.labelGap,
    this.motion,
    this.selectable = false,
  });

  final List<StreakDay> days;

  // null draws the week as it stands.
  final StreakCelebrationMotion? motion;

  // Space between a day's circle and its name.
  final double labelGap;

  // Whether a tap on a day checks or unchecks it.
  final bool selectable;

  @override
  State<MyStreakWeek> createState() => _MyStreakWeekState();
}

class _MyStreakWeekState extends State<MyStreakWeek> {
  // Whether each day is checked now: the days as given, then as tapped.
  late List<bool> _kept = _given;

  List<bool> get _given => [for (final day in widget.days) day.isDone];

  @override
  void didUpdateWidget(MyStreakWeek oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A different week replaces what was tapped.
    final given = _given;
    final before = [for (final day in oldWidget.days) day.isDone];
    if (!listEquals(before, given)) _kept = given;
  }

  void _toggle(int index) => setState(() => _kept[index] = !_kept[index]);

  @override
  Widget build(BuildContext context) {
    final motion = widget.motion;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final (index, day) in widget.days.indexed)
          Flexible(
            child: _Day(
              day: day,
              isKept: _kept[index],
              labelGap: widget.labelGap,
              pop: motion?.dayPop[index] ?? 1,
              fill: motion?.dayFill[index] ?? (day.isDone ? 1 : 0),
              onTap: widget.selectable ? () => _toggle(index) : null,
            ),
          ),
      ],
    );
  }
}

class _Day extends StatefulWidget {
  const _Day({
    required this.day,
    required this.isKept,
    required this.labelGap,
    required this.pop,
    required this.fill,
    this.onTap,
  });

  final StreakDay day;

  // Whether the day is checked now, which a tap changes.
  final bool isKept;
  final double labelGap;

  // The circle's size, as a share of its own, and how far a kept day has filled
  // from the grey to the brand color, as the celebration plays them in.
  final double pop;
  final double fill;

  // null leaves the day as it is drawn.
  final VoidCallback? onTap;

  @override
  State<_Day> createState() => _DayState();
}

class _DayState extends State<_Day> with TickerProviderStateMixin {
  // A tap's own pop, on top of the celebration's. Unbounded, since it
  // overshoots full size.
  late final AnimationController _bump = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  // How filled the day is once it has been tapped: 0 is grey, 1 the brand color.
  late final AnimationController _fill = AnimationController(vsync: this);
  bool _tapped = false;

  @override
  void didUpdateWidget(_Day oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isKept == widget.isKept) return;

    // Carries on from how filled the day is on screen, which may still be the
    // celebration's.
    final target = widget.isKept ? 1.0 : 0.0;
    final shown = _tapped ? _fill.value : oldWidget.fill.clamp(0.0, 1.0);
    _tapped = true;

    // A phone set to reduce motion changes the day without the show.
    if (MediaQuery.disableAnimationsOf(context)) {
      _bump.value = 1;
      _fill.value = target;
      return;
    }

    _fill.value = shown;
    _fill.springTo(target, SpringConstants.effectsDefault);
    _bump.springTo(
      1,
      SpringConstants.celebration,
      from: 1,
      velocity: widget.isKept
          ? MyStreakConstants.dayTapKick
          : MyStreakConstants.dayTapDipKick,
    );
  }

  @override
  void dispose() {
    _bump.dispose();
    _fill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: widget.onTap != null,
      selected: widget.isKept,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: widget.labelGap,
          children: [
            AnimatedBuilder(
              animation: Listenable.merge([_bump, _fill]),
              builder: (context, child) {
                final filled = (_tapped ? _fill.value : widget.fill).clamp(
                  0.0,
                  1.0,
                );

                return Transform.scale(
                  scale: widget.pop * _bump.value,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.lerp(
                        colorScheme.surfaceContainer,
                        colorScheme.primary,
                        filled,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.all(
                        ThemeConstants.spacing2,
                      ),
                      child: HomeSvgIcon(
                        AssetsConstants.myStreakCheck,
                        size: ThemeConstants.iconSize24,
                        color: Color.lerp(
                          colorScheme.onSurfaceVariant,
                          colorScheme.onPrimary,
                          filled,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.day.labelKey.tr,
                maxLines: 1,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
