// ────────────────────────────────────────────────────────────────
// MyStreakRewardCard
// Figma's "Running Course Card" in the rewards: a 14-radius outlined card with
// the course (photo, title, its discount), a hairline, and the gift beside the
// reward price and the "Claim Now" button. Tapping it opens the reward sheet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_button_surface.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_icon_label.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/my_streak_constants.dart';
import '../models/streak_reward.dart';
import 'streak_reward_sheet.dart';

class MyStreakRewardCard extends StatelessWidget {
  const MyStreakRewardCard({super.key, required this.reward});

  final StreakReward reward;

  @override
  Widget build(BuildContext context) {
    final details = reward.details;

    return HomeCard(
      radius: ThemeConstants.radius14,
      borderColor: context.appColorExtension.outlineDim,
      // The whole card, "Claim Now" included, opens the reward sheet.
      onTap: details == null ? null : () => StreakRewardSheet.show(details),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          _Course(reward: reward),
          const Hairline(),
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
      spacing: ThemeConstants.spacing14,
      children: [
        HomeThumbnail(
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
              spacing: ThemeConstants.spacing8,
              children: [
                Text(
                  reward.title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                HomeIconLabel(
                  icon: AssetsConstants.myStreakDiscount,
                  label: LabelKeys.myStreakDiscount.trParams({
                    'count': '${reward.discountPercent}',
                  }),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  spacing: ThemeConstants.spacing6,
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
      spacing: ThemeConstants.spacing12,
      children: [
        HomeButtonSurface(
          color: colorScheme.primaryContainer,
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
          child: const HomeSvgIcon(
            AssetsConstants.profileGift,
            size: ThemeConstants.iconSize24,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing2,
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
          child: HomeButtonSurface(
            color: colorScheme.primary,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing16,
              vertical: ThemeConstants.spacing12,
            ),
            // Scales down on a narrow phone or with large text rather than
            // wrapping inside the button.
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  LabelKeys.myStreakClaimNow.tr,
                  maxLines: 1,
                  softWrap: false,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
