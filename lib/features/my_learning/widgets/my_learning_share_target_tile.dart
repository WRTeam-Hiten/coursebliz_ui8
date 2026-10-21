// ────────────────────────────────────────────────────────────────
// MyLearningShareTargetTile
// One network in the certificate dialog's share grid: its logo on a low
// surface square beside "Share on" over the network's name. A demo action: a
// tap shows the demo notice.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';
import 'package:foxora/features/my_learning/models/my_learning_share_target.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyLearningShareTargetTile extends StatelessWidget {
  const MyLearningShareTargetTile({required this.target, super.key});

  final MyLearningShareTarget target;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AppPressArea(
      onTap: showDemoNotice,
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                AppSpacing.s3,
              ),
              child: SizedBox.square(
                dimension: AppIconSize.s24,
                child: Center(
                  child: AppIcon(
                    target.iconAsset,
                    size: MyLearningConstants.shareLogoSize,
                  ),
                ),
              ),
            ),
          ),
          // Kept as Figma's two single lines: the Urdu caption is wider than
          // its half of the card, so the pair is scaled to fit it.
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.sHalf,
                children: [
                  Text(
                    AppStrings.myLearningShareOn.tr,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    target.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
