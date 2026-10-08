// ────────────────────────────────────────────────────────────────
// MyStreakGoalsCard
// Figma's "Streak Goals": the goals as a vertical path, each with its dot, a
// day pill and a progress bar, and a connector between one goal and the next.
// A reached goal shows the flame and a full bar, one under way the active dot
// and a part-filled bar, the rest the idle dot and an empty bar. Drawn
// static, as in Figma.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/spring_fill.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_section_heading.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';
import '../models/streak_goal.dart';

class MyStreakGoalsCard extends StatelessWidget {
  const MyStreakGoalsCard({super.key, required this.goals});

  final List<StreakGoal> goals;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      radius: ThemeConstants.radius24,
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          HomeSectionHeading(
            title: LabelKeys.myStreakGoalsTitle.tr,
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
          if (i < goals.length - 1) _GoalDivider(goal: goals[i]),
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
      spacing: ThemeConstants.spacing12,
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
      return HomeSvgIcon(
        AssetsConstants.homeStreak,
        size: ThemeConstants.iconSize24,
        color: Theme.of(context).colorScheme.primary,
      );
    }

    return HomeSvgIcon(
      goal.isStarted
          ? AssetsConstants.homeStatusActive
          : AssetsConstants.homeStatusIdle,
      size: ThemeConstants.iconSize24,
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
          borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing8,
            vertical: ThemeConstants.spacing4,
          ),
          // Scales down for a longer label or larger text instead of
          // wrapping inside the 70.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              LabelKeys.homeDurationDays.trParams({'count': '${goal.days}'}),
              maxLines: 1,
              style: theme.textTheme.labelSmall?.copyWith(
                color: goal.isHighlighted
                    ? colorScheme.primary
                    : colorScheme.onSurface,
              ),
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
    final pill = BorderRadius.circular(ThemeConstants.radiusPill);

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
        child: SpringFill(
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

// The 32 between two goals: the connector under the dot and a hairline running
// on to the card's edge. The connector is a solid line once the goal above it
// is reached, dashed in the brand color while it is under way and dashed grey
// while it is not started.
class _GoalDivider extends StatelessWidget {
  const _GoalDivider({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MyStreakConstants.goalDividerHeight,
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          SizedBox(
            width: ThemeConstants.iconSize24,
            child: _GoalConnector(goal: goal),
          ),
          const Expanded(child: Hairline()),
        ],
      ),
    );
  }
}

class _GoalConnector extends StatelessWidget {
  const _GoalConnector({required this.goal});

  final StreakGoal goal;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Figma draws the solid line as the same five bars with no gap. Touching
    // bars each anti-alias their fractional edge, which shows as faint seams,
    // so it is one bar here.
    final segments = goal.isReached
        ? 1
        : MyStreakConstants.goalConnectorSegments;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: ThemeConstants.spacing2,
      children: [
        for (var i = 0; i < segments; i++)
          Expanded(
            child: SizedBox(
              width: MyStreakConstants.goalConnectorWidth,
              child: ColoredBox(
                color: goal.isStarted
                    ? colorScheme.primary
                    : colorScheme.surfaceContainer,
              ),
            ),
          ),
      ],
    );
  }
}
