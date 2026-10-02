// ────────────────────────────────────────────────────────────────
// InstructorDetailsStatsCard
// Figma's "Instructor info Container": a radius-24 card holding the courses and
// students counts side by side as icon + value / name pairs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/icon_stat.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../../course_details/widgets/course_details_card.dart';
import '../models/instructor_details.dart';

class InstructorDetailsStatsCard extends StatelessWidget {
  const InstructorDetailsStatsCard({super.key, required this.details});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    return CourseDetailsCard(
      child: Row(
        spacing: ThemeConstants.spacing14,
        children: [
          Expanded(
            child: IconStat(
              icon: AssetsConstants.instructorDetailsStatCourses,
              value: '${details.coursesCount}',
              label: LabelKeys.instructorDetailsStatCourses.tr,
            ),
          ),
          Expanded(
            child: IconStat(
              icon: AssetsConstants.instructorDetailsStatStudents,
              value: LabelKeys.courseDetailsCountPlus.trParams({
                'count': NumberFormatters.compactCount(details.studentsCount),
              }),
              label: LabelKeys.instructorDetailsStatStudents.tr,
            ),
          ),
        ],
      ),
    );
  }
}
