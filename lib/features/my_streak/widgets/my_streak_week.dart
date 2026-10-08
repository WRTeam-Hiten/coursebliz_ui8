// ────────────────────────────────────────────────────────────────
// MyStreakWeek
// The week of the streak: seven days spread edge to edge as Figma's
// space-between row, each a round check (brand-filled once kept, grey if not)
// over its day name. Shared by the summary card (labels 6 under the circles)
// and the streak celebration's white card (4). Given a `motion` (the
// celebration's), each day pops in on its turn and a kept one fills with the
// brand color.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/streak_day.dart';
import 'streak_celebration_motion.dart';

// Each day takes its own width while it fits and no more than its seventh of
// the row, so a longer label (Urdu, large text) scales down instead of
// overflowing.
class MyStreakWeek extends StatelessWidget {
  const MyStreakWeek({
    super.key,
    required this.days,
    required this.labelGap,
    this.motion,
  });

  final List<StreakDay> days;

  // null draws the week as it stands.
  final StreakCelebrationMotion? motion;

  // Space between a day's circle and its name.
  final double labelGap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final (index, day) in days.indexed)
          Flexible(
            child: _Day(
              day: day,
              labelGap: labelGap,
              pop: motion?.dayPop[index] ?? 1,
              fill: motion?.dayFill[index] ?? (day.isDone ? 1 : 0),
            ),
          ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({
    required this.day,
    required this.labelGap,
    required this.pop,
    required this.fill,
  });

  final StreakDay day;
  final double labelGap;

  // The circle's size, as a share of its own, and how far a kept day has filled
  // from the grey to the brand color.
  final double pop;
  final double fill;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final filled = fill.clamp(0.0, 1.0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: labelGap,
      children: [
        Transform.scale(
          scale: pop,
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
              padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing2),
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
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            day.labelKey.tr,
            maxLines: 1,
            style: theme.textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
