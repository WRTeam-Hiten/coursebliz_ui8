// ────────────────────────────────────────────────────────────────
// MyStreakSummaryCard
// Figma's "Streak Container": the flame, "23 Day's Streak" and its line of
// encouragement, the week with the days kept checked, and the black "Complete
// Lesson" pill, which opens the streak celebration with this streak.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/my_streak.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_info.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_week.dart';
import 'package:get/get.dart';

class MyStreakSummaryCard extends StatelessWidget {
  const MyStreakSummaryCard({required this.streak, super.key});

  final MyStreak streak;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          MyStreakInfo(
            days: streak.days,
            flameSize: MyStreakConstants.flameSize,
            titleColor: colorScheme.onSurface,
            messageColor: colorScheme.onSurfaceVariant,
          ),
          MyStreakWeek(days: streak.week, labelGap: AppSpacing.s1Half),
          AppPillButton(
            label: AppStrings.myStreakCompleteLesson.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            // The demo's lesson-completed moment: opens the celebration with
            // this streak.
            onTap: () => unawaited(
              Get.toNamed<void>(
                AppRoutes.streakCelebration,
                arguments: streak,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
