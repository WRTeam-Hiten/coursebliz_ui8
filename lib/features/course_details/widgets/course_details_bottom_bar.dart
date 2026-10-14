// ────────────────────────────────────────────────────────────────
// CourseDetailsBottomBar
// Figma's "Bottom Action": a white bar with a top outline and an upward
// shadow holding the Free Preview and Enroll Now pills. Free Preview opens the
// course's player and Enroll Now its checkout.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/course_details_constants.dart';
import 'course_details_action_pills.dart';

class CourseDetailsBottomBar extends StatelessWidget {
  const CourseDetailsBottomBar({super.key, this.course});

  // The course the screen was opened on; null when it was opened without one.
  final HomeCourse? course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: CourseDetailsConstants.shadowAlpha,
            ),
            offset: const Offset(0, -CourseDetailsConstants.shadowOffsetY),
            blurRadius: CourseDetailsConstants.shadowBlur,
          ),
        ],
      ),
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: CourseDetailsActionPills(
            onFreePreview: () =>
                Get.toNamed(AppRoutes.myCourse, arguments: course),
            onEnrollNow: () =>
                Get.toNamed(AppRoutes.checkout, arguments: course),
          ),
        ),
      ),
    );
  }
}
