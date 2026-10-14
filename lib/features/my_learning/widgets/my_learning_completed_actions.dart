// ────────────────────────────────────────────────────────────────
// MyLearningCompletedActions
// Figma's "Action Button Container" under a finished course: a square icon
// button, then the course's next step filling the rest of the row — "Claim
// Certificate" and "Rate Now" in the brand's container color, "Edit Review"
// outlined on the low surface. The square button has nothing to do yet, so it
// only answers a tap with the press squeeze.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/constants/home_constants.dart';
import '../../home/widgets/home_button_surface.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/my_learning_completed_course.dart';

class MyLearningCompletedActions extends StatelessWidget {
  const MyLearningCompletedActions({
    super.key,
    required this.action,
    required this.iconAsset,
    this.onActionTap,
  });

  final MyLearningCourseAction action;
  final String iconAsset;

  // Tapping the action; null leaves it still.
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final outlined = action == MyLearningCourseAction.editReview;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        HomeButtonSurface(
          color: colorScheme.surfaceContainerLow,
          onTap: pressOnly,
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
          child: HomeSvgIcon(iconAsset, size: ThemeConstants.iconSize18),
        ),
        Expanded(
          child: HomeButtonSurface(
            color: outlined
                ? colorScheme.surfaceContainerLow
                : colorScheme.primaryContainer,
            borderColor: outlined ? context.appColorExtension.outlineDim : null,
            onTap: onActionTap,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HomeConstants.courseButtonHorizontalPadding,
              vertical: ThemeConstants.spacing12,
            ),
            child: Center(
              // Scales down if a narrow card or larger text leaves the button
              // less than the label and its 16 padding need.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  _label.tr,
                  maxLines: 1,
                  softWrap: false,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: outlined
                        ? colorScheme.onSurface
                        : colorScheme.primary,
                  ),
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
      LabelKeys.myLearningClaimCertificate,
    MyLearningCourseAction.editReview => LabelKeys.myLearningEditReview,
    MyLearningCourseAction.rateNow => LabelKeys.myLearningRateNow,
  };
}
