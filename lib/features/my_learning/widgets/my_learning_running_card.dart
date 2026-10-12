// ────────────────────────────────────────────────────────────────
// MyLearningRunningCard
// Figma's "Running Course Card": a white card with the course (thumbnail,
// title, chapters done, hours left), a hairline, and the chapter the learner
// is on with its play button, which opens My Course. The course and chapter
// rows are Home's "Keep it Up" card's.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_chapter_row.dart';
import '../../home/widgets/home_running_course_info.dart';
import '../constants/my_learning_constants.dart';
import '../models/my_learning_running_course.dart';

class MyLearningRunningCard extends StatelessWidget {
  const MyLearningRunningCard({super.key, required this.course});

  final MyLearningRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          HomeRunningCourseInfo(
            imageAsset: course.imageAsset,
            title: course.title,
            completedChapters: course.completedChapters,
            totalChapters: course.totalChapters,
            hoursLeft: course.hoursLeft,
          ),
          const Hairline(),
          HomeChapterRow(
            chapter: course.chapter,
            statDividerHeight: MyLearningConstants.chapterStatDividerHeight,
            onPlay: () => Get.toNamed(AppRoutes.myCourse),
          ),
        ],
      ),
    );
  }
}
