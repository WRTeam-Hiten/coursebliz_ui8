// ────────────────────────────────────────────────────────────────
// MyLearningCompletedCard
// Figma's "Running Course Card" in its Completed form: the course (thumbnail,
// title, chapters done, hours left), a hairline, and the course's next-step
// buttons in place of the chapter row. `onActionTap` is the action button's
// tap.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_running_course_info.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_learning/models/my_learning_completed_course.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_completed_actions.dart';

class MyLearningCompletedCard extends StatelessWidget {
  const MyLearningCompletedCard({
    required this.course,
    super.key,
    this.onActionTap,
  });

  final MyLearningCompletedCourse course;
  final VoidCallback? onActionTap;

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
          MyLearningCompletedActions(
            action: course.action,
            iconAsset: course.iconAsset,
            iconLabel: course.iconLabel,
            onActionTap: onActionTap,
          ),
        ],
      ),
    );
  }
}
