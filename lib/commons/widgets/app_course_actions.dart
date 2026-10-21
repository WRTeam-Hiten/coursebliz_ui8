// ────────────────────────────────────────────────────────────────
// AppCourseActions
// The Free Preview and Enroll Now pills side by side, 12 apart, as the Course
// Details bottom bar and the My Course Chapter Details sheet both draw them.
// Each pill runs the callback it is given.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// The Free Preview and Enroll Now pills side by side.
class AppCourseActions extends StatelessWidget {
  /// Runs [onFreePreview] or [onEnrollNow] when a pill is tapped.
  const AppCourseActions({
    required this.onFreePreview,
    required this.onEnrollNow,
    super.key,
  });

  /// Called by the Free Preview pill.
  final VoidCallback onFreePreview;

  /// Called by the Enroll Now pill.
  final VoidCallback onEnrollNow;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: AppSpacing.s3,
      children: [
        Expanded(
          child: AppPillButton(
            label: AppStrings.courseDetailsFreePreview.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: colorScheme.surfaceDim,
            onTap: onFreePreview,
          ),
        ),
        Expanded(
          child: AppPillButton(
            label: AppStrings.homeEnrollNow.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            onTap: onEnrollNow,
          ),
        ),
      ],
    );
  }
}
