// ────────────────────────────────────────────────────────────────
// MyLearningCompletedActions
// Figma's "Action Button Container" under a finished course: a square icon
// button, then the course's next step filling the rest of the row — "Claim
// Certificate" and "Rate Now" in the brand's container color, "Edit Review"
// outlined on the low surface. The square button is a demo action: a tap
// shows the demo notice. Both answer taps across at least 44 × 44.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button_surface.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';
import 'package:foxora/features/my_learning/models/my_learning_course_action.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyLearningCompletedActions extends StatelessWidget {
  const MyLearningCompletedActions({
    required this.action,
    required this.iconAsset,
    required this.iconLabel,
    super.key,
    this.onActionTap,
  });

  final MyLearningCourseAction action;
  final String iconAsset;

  /// The square button's screen-reader label (an AppStrings key).
  final String iconLabel;

  // Tapping the action; null leaves it still.
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isOutlined = action == MyLearningCourseAction.editReview;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s3,
      children: [
        Semantics(
          button: true,
          label: iconLabel.tr,
          excludeSemantics: true,
          child: AppTapTarget(
            child: AppButtonSurface(
              color: colorScheme.surfaceContainerLow,
              onTap: showDemoNotice,
              padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
              child: AppIcon(iconAsset, size: AppIconSize.s18),
            ),
          ),
        ),
        Expanded(
          child: AppButtonSurface(
            color: isOutlined
                ? colorScheme.surfaceContainerLow
                : colorScheme.primaryContainer,
            borderColor: isOutlined ? context.appColors.outlineDim : null,
            onTap: onActionTap,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: MyLearningConstants.actionHorizontalPadding,
              vertical: AppSpacing.s3,
            ),
            child: Center(
              child: Text(
                _label.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: isOutlined
                      ? colorScheme.onSurface
                      : colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String get _label => switch (action) {
    MyLearningCourseAction.claimCertificate =>
      AppStrings.myLearningClaimCertificate,
    MyLearningCourseAction.editReview => AppStrings.myLearningEditReview,
    MyLearningCourseAction.rateNow => AppStrings.myLearningRateNow,
  };
}
