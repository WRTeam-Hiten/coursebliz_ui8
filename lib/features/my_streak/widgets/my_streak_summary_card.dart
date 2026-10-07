// ────────────────────────────────────────────────────────────────
// MyStreakSummaryCard
// Figma's "Streak Container": the flame, "23 Day's Streak" and its line of
// encouragement, the week with the days kept checked, and the black "Complete
// Lesion" pill. Drawn static, as in Figma.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';
import '../models/my_streak.dart';
import '../models/streak_day.dart';

class MyStreakSummaryCard extends StatelessWidget {
  const MyStreakSummaryCard({super.key, required this.streak});

  final MyStreak streak;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return HomeCard(
      radius: ThemeConstants.radius24,
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          _Info(days: streak.days),
          _Week(days: streak.week),
          CourseDetailsPill(
            label: LabelKeys.myStreakCompleteLesson.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleStyle = theme.textTheme.headlineMedium;

    return Column(
      spacing: ThemeConstants.spacing8,
      children: [
        const HomeSvgIcon(
          AssetsConstants.profileStreak,
          size: MyStreakConstants.flameSize,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing6,
          children: [
            Text(
              LabelKeys.myStreakDaysTitle.trParams({'count': '$days'}),
              textAlign: TextAlign.center,
              style: titleStyle?.copyWith(
                color: theme.colorScheme.onSurface,
                fontVariations: [
                  FontVariation.weight(
                    (titleStyle.fontWeight ?? FontWeight.w700).value.toDouble(),
                  ),
                  const FontVariation.opticalSize(
                    MyStreakConstants.titleOpticalSize,
                  ),
                ],
              ),
            ),
            Text(
              LabelKeys.myStreakMessage.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// Seven days spread edge to edge as Figma's space-between row. Each takes its
// own width while it fits and no more than its seventh of the row, so a longer
// label (Urdu, large text) scales down instead of overflowing.
class _Week extends StatelessWidget {
  const _Week({required this.days});

  final List<StreakDay> days;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [for (final day in days) Flexible(child: _Day(day: day))],
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.day});

  final StreakDay day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: ThemeConstants.spacing6,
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
