// ────────────────────────────────────────────────────────────────
// CourseDetailsStatsCard
// Figma's "Course Stats Container": a 2 x 2 grid of icon + value / name
// pairs (chapters, milestones, lectures, level).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/icon_stat.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../models/course_details.dart';
import 'course_details_card.dart';

class CourseDetailsStatsCard extends StatelessWidget {
  const CourseDetailsStatsCard({super.key, required this.details});

  final CourseDetails details;

  @override
  Widget build(BuildContext context) {
    return CourseDetailsCard(
      child: Column(
        spacing: ThemeConstants.spacing14,
        children: [
          Row(
            spacing: ThemeConstants.spacing14,
            children: [
              Expanded(
                child: IconStat(
                  icon: AssetsConstants.courseDetailsStatChapters,
                  value: '${details.chapters.length}',
                  label: LabelKeys.courseDetailsStatChapters.tr,
                ),
              ),
              Expanded(
                child: IconStat(
                  icon: AssetsConstants.courseDetailsStatMilestones,
                  value: _plus(details.milestones),
                  label: LabelKeys.courseDetailsStatMilestones.tr,
                ),
              ),
            ],
          ),
          Row(
            spacing: ThemeConstants.spacing14,
            children: [
              Expanded(
                child: IconStat(
                  icon: AssetsConstants.courseDetailsStatLectures,
                  value: _plus(details.lectures),
                  label: LabelKeys.courseDetailsStatLectures.tr,
                ),
              ),
              Expanded(
                child: IconStat(
                  icon: AssetsConstants.courseDetailsStatLevel,
                  value: details.level,
                  label: LabelKeys.courseDetailsStatLevel.tr,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _plus(int count) =>
      LabelKeys.courseDetailsCountPlus.trParams({'count': '$count'});
}
