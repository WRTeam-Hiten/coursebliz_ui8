// ────────────────────────────────────────────────────────────────
// HomeRunningCourseSection
// Gray panel: "Keep it Up" heading (no View All) > the in-progress
// course card (thumbnail/stats, 2 chapters, Start Learning). Start Learning
// opens the course's Course Details.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../constants/home_constants.dart';
import '../models/home_running_course.dart';
import 'home_card.dart';
import 'home_chapter_row.dart';
import 'home_running_course_info.dart';
import 'home_section.dart';
import 'home_text_action.dart';

class HomeRunningCourseSection extends StatelessWidget {
  const HomeRunningCourseSection({super.key, required this.course});

  final HomeRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: LabelKeys.homeKeepItUp.tr,
      showViewAll: false,
      child: _RunningCourseCard(course: course),
    );
  }
}

class _RunningCourseCard extends StatelessWidget {
  const _RunningCourseCard({required this.course});

  final HomeRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          HomeRunningCourseInfo(
            imageAsset: course.imageAsset,
            title: course.title,
            completedChapters: course.completedChapters,
            totalChapters: course.totalChapters,
            hoursLeft: course.hoursLeft,
          ),
          const _Hairline(),
          Column(
            children: [
              for (final (index, chapter) in course.chapters.indexed) ...[
                if (index > 0) const _ProgressConnector(),
                HomeChapterRow(
                  chapter: chapter,
                  onPlay: () =>
                      Get.toNamed(AppRoutes.myCourse, arguments: course.course),
                ),
              ],
            ],
          ),
          const _Hairline(),
          HomeTextAction(
            label: LabelKeys.homeStartLearning.tr,
            icon: AssetsConstants.homeStartLearningArrow,
            onTap: () =>
                Get.toNamed(AppRoutes.courseDetails, arguments: course.course),
          ),
        ],
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: ThemeConstants.hairlineThickness,
      thickness: ThemeConstants.hairlineThickness,
    );
  }
}

// The dashed vertical connector + horizontal rule between the two chapter
// rows (Figma: 5 short primary-colored bars beside a hairline divider).
class _ProgressConnector extends StatelessWidget {
  const _ProgressConnector();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: HomeConstants.connectorHeight,
      child: Row(
        children: [
          SizedBox(
            width: HomeConstants.chapterStatusIconSize,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < HomeConstants.connectorBarCount; i++)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(
                        HomeConstants.connectorBarRadius,
                      ),
                    ),
                    child: const SizedBox(
                      width: HomeConstants.connectorBarWidth,
                      height: HomeConstants.connectorBarHeight,
                    ),
                  ),
              ],
            ),
          ),
          const Expanded(child: _Hairline()),
        ],
      ),
    );
  }
}
