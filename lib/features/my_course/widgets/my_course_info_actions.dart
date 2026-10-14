// ────────────────────────────────────────────────────────────────
// MyCourseInfoActions
// Figma's "Outcomes or Requirements" list on the Course Info tab: four
// low-surface rows (Resources, Course Certificates, Share this course, Rate
// this course), each a 24px icon beside a line of body text, 12 apart.
// Resources opens its page, Course Certificates its sheet and Rate this course
// the Ratings & Reviews screen; Share has nowhere to go yet, so it only answers
// the tap.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../course_certificates/widgets/course_certificates_sheet.dart';
import '../../course_details/models/course_details.dart';
import '../../home/widgets/home_svg_icon.dart';

void _openResources() => Get.toNamed(AppRoutes.resources);

class MyCourseInfoActions extends StatelessWidget {
  const MyCourseInfoActions({super.key, required this.details});

  // The course whose reviews Rate this course opens.
  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    // In the order the list draws them.
    final actions = <({String icon, String label, VoidCallback onTap})>[
      (
        icon: AssetsConstants.myCourseResources,
        label: LabelKeys.myCourseInfoResources,
        onTap: _openResources,
      ),
      (
        icon: AssetsConstants.myCourseCertificates,
        label: LabelKeys.myCourseInfoCertificates,
        onTap: CourseCertificatesSheet.show,
      ),
      (
        icon: AssetsConstants.myCourseShareCourse,
        label: LabelKeys.myCourseInfoShare,
        onTap: pressOnly,
      ),
      (
        icon: AssetsConstants.myCourseRate,
        label: LabelKeys.myCourseInfoRate,
        onTap: () => Get.toNamed(AppRoutes.ratingsReviews, arguments: details),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing12,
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
          borderRadius: BorderRadius.circular(ThemeConstants.radius12),
        ),
        // The ripple is drawn over the row's fill, clipped to its corners by
        // the InkWell itself (a clip around the row would shift its pixels).
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing12,
              ),
              child: Row(
                spacing: ThemeConstants.spacing12,
                children: [
                  HomeSvgIcon(icon, size: ThemeConstants.iconSize24),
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
