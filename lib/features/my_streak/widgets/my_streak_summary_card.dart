// ────────────────────────────────────────────────────────────────
// MyStreakSummaryCard
// Figma's "Streak Container": the flame, "23 Day's Streak" and its line of
// encouragement, the week with the days kept checked, and the black "Complete
// Lesion" pill, which opens the streak celebration.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_card.dart';
import '../constants/my_streak_constants.dart';
import '../models/my_streak.dart';
import 'my_streak_info.dart';
import 'my_streak_week.dart';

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
          MyStreakInfo(
            days: streak.days,
            flameSize: MyStreakConstants.flameSize,
            titleColor: colorScheme.onSurface,
            messageColor: colorScheme.onSurfaceVariant,
          ),
          MyStreakWeek(days: streak.week, labelGap: ThemeConstants.spacing6),
          CourseDetailsPill(
            label: LabelKeys.myStreakCompleteLesson.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            // Stands in for finishing a lesson until the app has a real
            // lesson-completed moment to show the celebration from.
            onTap: () => Get.toNamed(AppRoutes.streakCelebration),
          ),
        ],
      ),
    );
  }
}
