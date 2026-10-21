// ────────────────────────────────────────────────────────────────
// MyStreakWeek
// The week of the streak: seven days spread edge to edge as Figma's
// space-between row, each a round check (brand-filled once kept, grey if not)
// over its day name. Shared by the summary card (labels 6 under the circles)
// and the streak celebration's white card (4). Given a `motion` (the
// celebration's), each day pops in on its turn and a kept one fills with the
// brand color. Made `isSelectable` (the celebration's), a tap on a day checks or
// unchecks it, popping it on a spring as the favorite heart does; each day
// then answers taps across 44 and reads as "<day>, streak kept/missed".
// Local state: which days are checked, and each day's tap springs.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/streak_day.dart';
import 'package:foxora/features/my_streak/widgets/streak_celebration_motion.dart';
import 'package:foxora/utils/spring_animation.dart';
import 'package:get/get.dart';

// Each day takes its own width while it fits and no more than its seventh of
// the row, so a longer label (Urdu, large text) ends in an ellipsis instead of
// overflowing.
class MyStreakWeek extends StatefulWidget {
  const MyStreakWeek({
    required this.days,
    required this.labelGap,
    super.key,
    this.motion,
    this.isSelectable = false,
  });

  final List<StreakDay> days;

  // null draws the week as it stands.
  final StreakCelebrationMotion? motion;

  // Space between a day's circle and its name.
  final double labelGap;

  // Whether a tap on a day checks or unchecks it.
  final bool isSelectable;

  // The translation key of each weekday's short name.
  static const Map<int, String> dayLabelKeys = {
    DateTime.monday: AppStrings.myStreakDayMon,
    DateTime.tuesday: AppStrings.myStreakDayTue,
    DateTime.wednesday: AppStrings.myStreakDayWed,
    DateTime.thursday: AppStrings.myStreakDayThu,
    DateTime.friday: AppStrings.myStreakDayFri,
    DateTime.saturday: AppStrings.myStreakDaySat,
    DateTime.sunday: AppStrings.myStreakDaySun,
  };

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
              onTap: widget.isSelectable ? () => _toggle(index) : null,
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
    unawaited(_fill.springTo(target, SpringConstants.effectsDefault));
    unawaited(
      _bump.springTo(
        1,
        SpringConstants.celebration,
        from: 1,
        velocity: widget.isKept
            ? MyStreakConstants.dayTapKick
            : MyStreakConstants.dayTapDipKick,
      ),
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

    final label = (MyStreakWeek.dayLabelKeys[widget.day.weekday] ?? '').tr;
    final day = GestureDetector(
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
                      AppSpacing.sHalf,
                    ),
                    child: AppIcon(
                      AppAssets.myStreakCheck,
                      size: AppIconSize.s24,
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
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );

    return Semantics(
      button: widget.onTap != null,
      selected: widget.isKept,
      label:
          (widget.isKept
                  ? AppStrings.myStreakDayKept
                  : AppStrings.myStreakDayMissed)
              .trParams({'day': label}),
      excludeSemantics: true,
      child: widget.onTap == null ? day : AppTapTarget(child: day),
    );
  }
}
