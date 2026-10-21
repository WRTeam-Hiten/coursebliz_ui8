// ────────────────────────────────────────────────────────────────
// MyStreakGoalsCard
// Figma's "Streak Goals": the goals as a vertical path, each with its dot, a
// day pill and a progress bar, and a connector between one goal and the next.
// A reached goal shows the flame and a full bar, one under way the active dot
// and a part-filled bar, the rest the idle dot and an empty bar. Each bar
// fills from empty to its goal's progress when the card appears.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_section_header.dart';
import 'package:foxora/commons/widgets/app_spring_fill.dart';
import 'package:foxora/commons/widgets/app_step_connector.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/streak_goal.dart';
import 'package:get/get.dart';

class MyStreakGoalsCard extends StatelessWidget {
  const MyStreakGoalsCard({required this.goals, super.key});

  final List<StreakGoal> goals;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          AppSectionHeader(
            title: AppStrings.myStreakGoalsTitle.tr,
            showViewAll: false,
          ),
          _Goals(goals: goals),
        ],
      ),
    );
  }
}

// Figma's "Sections Container": the goals and their dividers, with no gap
// between them.
class _Goals extends StatelessWidget {
  const _Goals({required this.goals});

  final List<StreakGoal> goals;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < goals.length; i++) ...[
          _GoalItem(goal: goals[i]),
          // The connector is solid once the goal above it is reached, dashed
          // in the brand color while it is under way and grey before that.
          if (i < goals.length - 1)
            if (goals[i].isReached)
              const AppStepConnector.solid()
            else
              AppStepConnector.dashed(isLit: goals[i].isStarted),
        ],
      ],
    );
  }
}

class _GoalItem extends StatelessWidget {
  const _GoalItem({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s3,
      children: [
        _GoalDot(goal: goal),
        _GoalPill(goal: goal),
        Expanded(child: _GoalBar(goal: goal)),
      ],
    );
  }
}

class _GoalDot extends StatelessWidget {
  const _GoalDot({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    if (goal.isReached) {
      return AppIcon(
        AppAssets.homeStreak,
        size: AppIconSize.s24,
        color: Theme.of(context).colorScheme.primary,
      );
    }

    return AppIcon(
      goal.isStarted ? AppAssets.homeStatusActive : AppAssets.homeStatusIdle,
      size: AppIconSize.s24,
    );
  }
}

class _GoalPill extends StatelessWidget {
  const _GoalPill({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizedBox(
      width: MyStreakConstants.goalPillWidth,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: goal.isHighlighted
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s2,
            vertical: AppSpacing.s1,
          ),
          // A longer label or larger text wraps inside the 70.
          child: Text(
            AppStrings.homeDurationDays.trParams({'count': '${goal.days}'}),
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: goal.isHighlighted
                  ? colorScheme.primary
                  : colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

class _GoalBar extends StatelessWidget {
  const _GoalBar({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final pill = BorderRadius.circular(AppRadius.pill);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: goal.isStarted
            ? colorScheme.primaryFixedDim
            : colorScheme.surfaceContainerLow,
        borderRadius: pill,
      ),
      child: SizedBox(
        height: MyStreakConstants.goalBarHeight,
        // Fills from empty to the goal's progress when the card appears.
        child: AppSpringFill(
          builder: (context, fill) => FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: (goal.progress * fill).clamp(0.0, 1.0),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: pill,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
