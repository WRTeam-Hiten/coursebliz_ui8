// ────────────────────────────────────────────────────────────────
// CourseDetailsStatsCard
// Figma's "Course Stats Container": a 2 x 2 grid of icon + value / name
// pairs (chapters, milestones, lectures, level).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_icon_stat.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class CourseDetailsStatsCard extends StatelessWidget {
  const CourseDetailsStatsCard({required this.details, super.key});

  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    return AppDetailsCard(
      child: Column(
        spacing: AppSpacing.s3Half,
        children: [
          Row(
            spacing: AppSpacing.s3Half,
            children: [
              Expanded(
                child: AppIconStat(
                  icon: AppAssets.courseDetailsStatChapters,
                  value: '${details.chapters.length}',
                  label: AppStrings.courseDetailsStatChapters.tr,
                ),
              ),
              Expanded(
                child: AppIconStat(
                  icon: AppAssets.courseDetailsStatMilestones,
                  value: _plus(details.milestones),
                  label: AppStrings.courseDetailsStatMilestones.tr,
                ),
              ),
            ],
          ),
          Row(
            spacing: AppSpacing.s3Half,
            children: [
              Expanded(
                child: AppIconStat(
                  icon: AppAssets.courseDetailsStatLectures,
                  value: _plus(details.lectures),
                  label: AppStrings.courseDetailsStatLectures.tr,
                ),
              ),
              Expanded(
                child: AppIconStat(
                  icon: AppAssets.courseDetailsStatLevel,
                  value: details.level,
                  label: AppStrings.courseDetailsStatLevel.tr,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _plus(int count) =>
      AppStrings.courseDetailsCountPlus.trParams({'count': '$count'});
}
