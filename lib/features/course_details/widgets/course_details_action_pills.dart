// ────────────────────────────────────────────────────────────────
// CourseDetailsActionPills
// The Free Preview and Enroll Now pills side by side, 12 apart, as the Course
// Details bottom bar and the My Course Chapter Details sheet both draw them.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import 'course_details_pill.dart';

class CourseDetailsActionPills extends StatelessWidget {
  const CourseDetailsActionPills({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.courseDetailsFreePreview.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: colorScheme.surfaceDim,
          ),
        ),
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.homeEnrollNow.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
          ),
        ),
      ],
    );
  }
}
