// ────────────────────────────────────────────────────────────────
// MyCourseInfoActions
// Figma's "Outcomes or Requirements" list on the Course Info tab: four
// low-surface rows (Resources, Course Certificates, Share this course, Rate
// this course), each a 24px icon beside a line of body text, 12 apart.
// Resources opens its page, Course Certificates its sheet and Rate this course
// the Ratings & Reviews screen; Share answers with the demo notice.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

void _openResources() => Get.toNamed<void>(AppRoutes.resources);

class MyCourseInfoActions extends StatelessWidget {
  const MyCourseInfoActions({required this.details, super.key});

  // The course whose reviews Rate this course opens.
  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    // In the order the list draws them.
    final actions = <({String icon, String label, VoidCallback onTap})>[
      (
        icon: AppAssets.myCourseResources,
        label: AppStrings.myCourseInfoResources,
        onTap: _openResources,
      ),
      (
        icon: AppAssets.myCourseCertificates,
        label: AppStrings.myCourseInfoCertificates,
        onTap: AppNavigator.showCertificates,
      ),
      (
        icon: AppAssets.myCourseShareCourse,
        label: AppStrings.myCourseInfoShare,
        onTap: showDemoNotice,
      ),
      (
        icon: AppAssets.myCourseRate,
        label: AppStrings.myCourseInfoRate,
        onTap: () => AppNavigator.openCourseReviews(details),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3,
      children: [
        for (final action in actions)
          _ActionRow(
            icon: action.icon,
            label: action.label.tr,
            onTap: action.onTap,
          ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.icon, required this.label, this.onTap});

  final String icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: onTap != null,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        // The ripple is drawn over the row's fill, clipped to its corners by
        // the InkWell itself (a clip around the row would shift its pixels).
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.md),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                AppSpacing.s3,
              ),
              child: Row(
                spacing: AppSpacing.s3,
                children: [
                  AppIcon(icon, size: AppIconSize.s24),
                  Expanded(
                    child: Text(
                      label,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
