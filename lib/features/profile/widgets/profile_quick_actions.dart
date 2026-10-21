// ────────────────────────────────────────────────────────────────
// ProfileQuickActions
// The two small white cards under the profile card: the learning streak (on a
// warning-tinted icon box) and the rewards earned (on a brand-tinted one). Both
// open My Streak.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/profile/constants/profile_constants.dart';
import 'package:foxora/features/profile/models/profile_user.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

void _openMyStreak() => Get.toNamed<void>(AppRoutes.myStreak);

class ProfileQuickActions extends StatelessWidget {
  const ProfileQuickActions({required this.user, super.key});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s4,
        children: [
          Expanded(
            child: _StatCard(
              iconAsset: AppAssets.profileStreak,
              iconBackground: context.appColors.warningContainer,
              value: AppStrings.profileStreakDays.trParams({
                'count': '${user.streakDays}',
              }),
              label: AppStrings.profileStreak.tr,
              onTap: _openMyStreak,
            ),
          ),
          Expanded(
            child: _StatCard(
              iconAsset: AppAssets.profileGift,
              iconBackground: Theme.of(context).colorScheme.primaryContainer,
              value: '${user.rewards}',
              label: AppStrings.profileRewards.tr,
              onTap: _openMyStreak,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.iconAsset,
    required this.iconBackground,
    required this.value,
    required this.label,
    required this.onTap,
  });

  final String iconAsset;
  final Color iconBackground;
  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      radius: AppRadius.md,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
      onTap: onTap,
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          SizedBox.square(
            dimension: ProfileConstants.statIconBoxSize,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Center(
                child: AppIcon(iconAsset, size: AppIconSize.s24),
              ),
            ),
          ),
          // Figma keeps each figure and caption on one line; one with no room
          // left ends in an ellipsis.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.sHalf,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
