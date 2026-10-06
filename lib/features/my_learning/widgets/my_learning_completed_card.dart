// ────────────────────────────────────────────────────────────────
// MyLearningCompletedCard
// Figma's "Running Course Card" in its Completed form: the course (thumbnail,
// title, chapters done, hours left), a hairline, and the course's next-step
// buttons in place of the chapter row. The course row is Home's "Keep it Up"
// card's. `onActionTap` is the action button's tap.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_running_course_info.dart';
import '../models/my_learning_completed_course.dart';
import 'my_learning_completed_actions.dart';

class MyLearningCompletedCard extends StatelessWidget {
  const MyLearningCompletedCard({
    super.key,
    required this.course,
    this.onActionTap,
  });

  final MyLearningCompletedCourse course;
  final VoidCallback? onActionTap;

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
          MyLearningCompletedActions(
            action: course.action,
            iconAsset: course.iconAsset,
            onActionTap: onActionTap,
          ),
        ],
      ),
    );
  }
}
