// ────────────────────────────────────────────────────────────────
// MyStreakRewardsCard
// Figma's "Goal Rewords", in the two designs it comes in. With a reward the
// heading carries "View All" above the reward card and the dots counting the
// rewards; with none it is the illustration and "Re Rewords Found". Which one
// shows follows `rewards`, so a reward arriving from the backend swaps the
// design with no other change. "View All" opens the rewards as a course list.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_section_heading.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';
import '../models/streak_reward.dart';
import '../repositories/data_repository.dart';
import 'my_streak_reward_card.dart';
import 'my_streak_reward_indicators.dart';

class MyStreakRewardsCard extends StatelessWidget {
  const MyStreakRewardsCard({super.key, required this.rewards});

  final List<StreakReward> rewards;

  static const MyStreakRepository _repository = MyStreakRepository();

  @override
  Widget build(BuildContext context) {
    final hasRewards = rewards.isNotEmpty;

    return HomeCard(
      radius: ThemeConstants.radius24,
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          HomeSectionHeading(
            title: LabelKeys.myStreakRewardsTitle.tr,
            showViewAll: hasRewards,
            onViewAll: () => Get.toNamed(
              AppRoutes.categoryCourses,
              arguments: _repository.getRewardsListing(
                title: LabelKeys.myStreakRewardsTitle.tr,
                rewards: rewards,
              ),
            ),
          ),
          if (hasRewards) ...[
            MyStreakRewardCard(reward: rewards.first),
            MyStreakRewardIndicators(count: rewards.length),
          ] else
            const _NoRewards(),
        ],
      ),
    );
  }
}

class _NoRewards extends StatelessWidget {
  const _NoRewards();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: ThemeConstants.spacing14,
      children: [
        HomeSvgIcon(
          AssetsConstants.exploreNoResults,
          size: MyStreakConstants.illustrationWidth,
          height: MyStreakConstants.illustrationHeight,
          recolor: MyStreakConstants.illustrationRecolor,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing6,
          children: [
            Text(
              LabelKeys.myStreakRewardsEmptyTitle.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              LabelKeys.myStreakRewardsEmptyMessage.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
