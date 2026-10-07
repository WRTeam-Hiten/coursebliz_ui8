// ────────────────────────────────────────────────────────────────
// MyStreakWeek
// The week of the streak: seven days spread edge to edge as Figma's
// space-between row, each a round check (brand-filled once kept, grey if not)
// over its day name. Shared by the summary card (labels 6 under the circles)
// and the streak celebration's white card (4).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/streak_day.dart';

// Each day takes its own width while it fits and no more than its seventh of
// the row, so a longer label (Urdu, large text) scales down instead of
// overflowing.
class MyStreakWeek extends StatelessWidget {
  const MyStreakWeek({super.key, required this.days, required this.labelGap});

  final List<StreakDay> days;

  // Space between a day's circle and its name.
  final double labelGap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final day in days)
          Flexible(
            child: _Day(day: day, labelGap: labelGap),
          ),
      ],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.day, required this.labelGap});

  final StreakDay day;
  final double labelGap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: labelGap,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: day.isDone
                ? colorScheme.primary
                : colorScheme.surfaceContainer,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing2),
            child: HomeSvgIcon(
              AssetsConstants.myStreakCheck,
              size: ThemeConstants.iconSize24,
              color: day.isDone
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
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
