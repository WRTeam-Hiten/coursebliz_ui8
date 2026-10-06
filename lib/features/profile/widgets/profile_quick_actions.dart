// ────────────────────────────────────────────────────────────────
// ProfileQuickActions
// The two small white cards under the profile card: the learning streak (on a
// warning-tinted icon box) and the rewards earned (on a brand-tinted one).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/profile_constants.dart';
import '../models/profile_user.dart';

class ProfileQuickActions extends StatelessWidget {
  const ProfileQuickActions({super.key, required this.user});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: ThemeConstants.spacing16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing16,
        children: [
          Expanded(
            child: _StatCard(
              iconAsset: AssetsConstants.profileStreak,
              iconBackground: context.appColorExtension.warningContainer,
              value: LabelKeys.profileStreakDays.trParams({
                'count': '${user.streakDays}',
              }),
              label: LabelKeys.profileStreak.tr,
            ),
          ),
          Expanded(
            child: _StatCard(
              iconAsset: AssetsConstants.profileGift,
              iconBackground: Theme.of(context).colorScheme.primaryContainer,
              value: '${user.rewards}',
              label: LabelKeys.profileRewards.tr,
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
  });

  final String iconAsset;
  final Color iconBackground;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(ThemeConstants.radius12),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
        child: Row(
          spacing: ThemeConstants.spacing12,
          children: [
            SizedBox.square(
              dimension: ProfileConstants.statIconBoxSize,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(ThemeConstants.radius8),
                ),
                child: Center(
                  child: HomeSvgIcon(
                    iconAsset,
                    size: ThemeConstants.iconSize24,
                  ),
                ),
              ),
            ),
            // Figma keeps each figure and caption on one line; a larger text
            // size shrinks them to the card instead of overflowing.
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: ThemeConstants.spacing2,
                  children: [
                    Text(
                      value,
                      style: textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      label,
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
