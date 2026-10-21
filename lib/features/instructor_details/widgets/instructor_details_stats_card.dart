// ────────────────────────────────────────────────────────────────
// InstructorDetailsStatsCard
// Figma's "Instructor info Container": a radius-24 card holding the courses and
// students counts side by side as icon + value / name pairs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_icon_stat.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class InstructorDetailsStatsCard extends StatelessWidget {
  const InstructorDetailsStatsCard({required this.details, super.key});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    return AppDetailsCard(
      child: Row(
        spacing: AppSpacing.s3Half,
        children: [
          Expanded(
            child: AppIconStat(
              icon: AppAssets.instructorDetailsStatCourses,
              value: '${details.coursesCount}',
              label: AppStrings.instructorDetailsStatCourses.tr,
            ),
          ),
          Expanded(
            child: AppIconStat(
              icon: AppAssets.instructorDetailsStatStudents,
              value: AppStrings.courseDetailsCountPlus.trParams({
                'count': NumberFormatters.compactCount(details.studentsCount),
              }),
              label: AppStrings.instructorDetailsStatStudents.tr,
            ),
          ),
        ],
      ),
    );
  }
}
