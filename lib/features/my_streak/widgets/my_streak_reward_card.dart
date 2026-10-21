// ────────────────────────────────────────────────────────────────
// MyStreakRewardCard
// Figma's "Running Course Card" in the rewards: a 14-radius outlined card with
// the course (photo, title, its discount), a hairline, and the gift beside the
// reward price and the "Claim Now" button. Tapping it opens the reward sheet
// (or, for a reward with no sheet content, shows the demo notice); what is
// picked there (view the course, claim the reward) is carried out here.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button_surface.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_icon_label.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/streak_reward.dart';
import 'package:foxora/features/my_streak/models/streak_reward_action.dart';
import 'package:foxora/features/my_streak/models/streak_reward_details.dart';
import 'package:foxora/features/my_streak/repositories/data_repository.dart';
import 'package:foxora/features/my_streak/widgets/streak_reward_sheet.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyStreakRewardCard extends StatelessWidget {
  const MyStreakRewardCard({required this.reward, super.key});

  final StreakReward reward;

  static const MyStreakRepository _repository = MyStreakRepository();

  Future<void> _openSheet(StreakRewardDetails details) async {
    final action = await StreakRewardSheet.show(details);
    switch (action) {
      case StreakRewardAction.claim:
        AppSnackbar.show(AppStrings.myStreakRewardClaimed.tr);
      case StreakRewardAction.viewCourse:
        try {
          final course = await _repository.fetchRewardCourse(details);
          await AppNavigator.openCourseDetails(course);
        } on Object {
          AppSnackbar.show(AppStrings.commonErrorMessage.tr);
        }
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = reward.details;

    return AppCard(
      radius: AppRadius.mdPlus,
      borderColor: context.appColors.outlineDim,
      // The whole card, "Claim Now" included, opens the reward sheet.
      // A reward the backend sent no sheet for says it is a demo instead.
      onTap: details == null
          ? showDemoNotice
          : () => unawaited(_openSheet(details)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          _Course(reward: reward),
          const AppHairline(),
          _Claim(reward: reward),
        ],
      ),
    );
  }
}

class _Course extends StatelessWidget {
  const _Course({required this.reward});

  final StreakReward reward;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: AppSpacing.s3Half,
      children: [
        AppThumbnail(
          asset: reward.imageAsset,
          size: MyStreakConstants.rewardThumbSize,
        ),
        Expanded(
          // Figma's info column is as high as the photo; a longer title grows
          // it instead.
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: MyStreakConstants.rewardThumbSize,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s2,
              children: [
                Text(
                  reward.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                AppIconLabel(
                  icon: AppAssets.myStreakDiscount,
                  label: AppStrings.myStreakDiscount.trParams({
                    'count': '${reward.discountPercent}',
                  }),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  spacing: AppSpacing.s1Half,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Claim extends StatelessWidget {
  const _Claim({required this.reward});

  final StreakReward reward;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: AppSpacing.s3,
      children: [
        AppButtonSurface(
          color: colorScheme.primaryContainer,
          padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
          child: const AppIcon(
            AppAssets.profileGift,
            size: AppIconSize.s24,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sHalf,
            children: [
              Text(
                NumberFormatters.price(reward.price),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                NumberFormatters.price(reward.originalPrice),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: AppButtonSurface(
            color: colorScheme.primary,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s4,
              vertical: AppSpacing.s3,
            ),
            // Wraps on a narrow phone or with large text.
            child: Center(
              child: Text(
                AppStrings.myStreakClaimNow.tr,
                textAlign: TextAlign.center,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
