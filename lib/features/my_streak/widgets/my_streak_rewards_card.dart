// ────────────────────────────────────────────────────────────────
// MyStreakRewardsCard
// Figma's "Goal Rewords", in the two designs it comes in. With rewards the
// heading carries "View All" above the reward cards, which page sideways one
// swipe at a time (AppSwipePager) over the bars counting them; a single
// reward shows its card alone, without bars. With none it is the illustration
// and "No Rewards Found". Which one shows follows `rewards`, so a reward
// arriving from the backend swaps the design with no other change. "View All"
// opens the rewards as a course list.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_page_indicator.dart';
import 'package:foxora/commons/widgets/app_section_header.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/commons/widgets/app_swipe_pager.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/streak_reward.dart';
import 'package:foxora/features/my_streak/repositories/data_repository.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_reward_card.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class MyStreakRewardsCard extends StatelessWidget {
  const MyStreakRewardsCard({required this.rewards, super.key});

  final List<StreakReward> rewards;

  static const MyStreakRepository _repository = MyStreakRepository();

  Future<void> _viewAll() async {
    try {
      final listing = await _repository.fetchRewardsListing(
        title: AppStrings.myStreakRewardsTitle.tr,
        rewards: rewards,
      );
      await AppNavigator.openCourseListing(listing);
    } on Object {
      AppSnackbar.show(AppStrings.commonErrorMessage.tr);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasRewards = rewards.isNotEmpty;

    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          AppSectionHeader(
            title: AppStrings.myStreakRewardsTitle.tr,
            showViewAll: hasRewards,
            onViewAll: () => unawaited(_viewAll()),
          ),
          if (rewards.length == 1)
            MyStreakRewardCard(reward: rewards.single)
          else if (hasRewards)
            _RewardPager(rewards: rewards)
          else
            const _NoRewards(),
        ],
      ),
    );
  }
}

// The reward cards side by side, one swipe apart, with the bars 14 under them.
class _RewardPager extends StatelessWidget {
  const _RewardPager({required this.rewards});

  final List<StreakReward> rewards;

  @override
  Widget build(BuildContext context) {
    return AppSwipePager(
      pages: [for (final reward in rewards) MyStreakRewardCard(reward: reward)],
      indicatorBuilder: (context, position) => Padding(
        padding: const EdgeInsetsDirectional.only(top: AppSpacing.s3Half),
        child: AppPageIndicator.bars(count: rewards.length, position: position),
      ),
    );
  }
}

class _NoRewards extends StatelessWidget {
  const _NoRewards();

  // The illustration's yellow accent as baked into explore_no_results.svg,
  // matched so this frame can draw it in the theme's warning amber.
  static const Color _exportedYellow = Color(0xFFFCCC42); // SVG export color

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      spacing: AppSpacing.s3Half,
      children: [
        AppIcon(
          AppAssets.exploreNoResults,
          size: MyStreakConstants.illustrationWidth,
          height: MyStreakConstants.illustrationHeight,
          recolor: {_exportedYellow: context.appColors.warning},
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s1Half,
          children: [
            Text(
              AppStrings.myStreakRewardsEmptyTitle.tr,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              AppStrings.myStreakRewardsEmptyMessage.tr,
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
