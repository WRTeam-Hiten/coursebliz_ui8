// ────────────────────────────────────────────────────────────────
// HomeRunningCourseSection
// Gray panel: "Keep it Up" heading (no View All) > the in-progress
// course card (thumbnail/stats, its chapters joined by a dashed connector,
// Start Learning). Start Learning opens the course's Course Details and an
// active chapter's play button opens My Course.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_chapter_row.dart';
import 'package:foxora/commons/widgets/app_running_course_info.dart';
import 'package:foxora/commons/widgets/app_step_connector.dart';
import 'package:foxora/commons/widgets/app_text_action.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/widgets/home_section.dart';
import 'package:get/get.dart';

class HomeRunningCourseSection extends StatelessWidget {
  const HomeRunningCourseSection({required this.course, super.key});

  final RunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: AppStrings.homeKeepItUp.tr,
      showViewAll: false,
      child: _RunningCourseCard(course: course),
    );
  }
}

class _RunningCourseCard extends StatelessWidget {
  const _RunningCourseCard({required this.course});

  final RunningCourse course;

  // Figma's 0.5 rules between the card's parts, which take their own height.
  static const Widget _divider = Divider(
    height: AppStroke.hairline,
    thickness: AppStroke.hairline,
  );

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          AppRunningCourseInfo(
            imageAsset: course.imageAsset,
            title: course.title,
            completedChapters: course.completedChapters,
            totalChapters: course.totalChapters,
            hoursLeft: course.hoursLeft,
          ),
          _divider,
          Column(
            children: [
              for (final (index, chapter) in course.chapters.indexed) ...[
                if (index > 0) const AppStepConnector.progress(),
                AppChapterRow(
                  chapter: chapter,
                  onPlay: () =>
                      AppNavigator.openMyCourse(course: course.course),
                ),
              ],
            ],
          ),
          _divider,
          AppTextAction(
            label: AppStrings.homeStartLearning.tr,
            icon: AppAssets.homeStartLearningArrow,
            onTap: () => AppNavigator.openCourseDetails(course.course),
          ),
        ],
      ),
    );
  }
}
