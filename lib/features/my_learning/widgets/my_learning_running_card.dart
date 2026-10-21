// ────────────────────────────────────────────────────────────────
// MyLearningRunningCard
// Figma's "Running Course Card": a white card with the course (thumbnail,
// title, chapters done, hours left), a hairline, and the chapter the learner
// is on with its play button, which opens My Course. The course and chapter
// rows are the shared running-course widgets.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_chapter_row.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_running_course_info.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/constants/my_learning_constants.dart';
import 'package:foxora/features/my_learning/models/my_learning_running_course.dart';

class MyLearningRunningCard extends StatelessWidget {
  const MyLearningRunningCard({required this.course, super.key});

  final MyLearningRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          AppRunningCourseInfo(
            imageAsset: course.course.imageAsset,
            title: course.course.title,
            completedChapters: course.course.completedChapters,
            totalChapters: course.course.totalChapters,
            hoursLeft: course.course.hoursLeft,
          ),
          const AppHairline(),
          AppChapterRow(
            chapter: course.chapter,
            statDividerHeight: MyLearningConstants.chapterStatDividerHeight,
            onPlay: () =>
                AppNavigator.openMyCourse(course: course.catalogCourse),
          ),
        ],
      ),
    );
  }
}
