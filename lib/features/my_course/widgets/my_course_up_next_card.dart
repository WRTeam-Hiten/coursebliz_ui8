// ────────────────────────────────────────────────────────────────
// MyCourseUpNextCard
// The low-surface card under the playing lesson listing the lectures lined
// up behind it, a hairline between each, the first marked "Up-Next". A
// chapter has a handful of lectures, so they are laid out in a Column.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';
import 'package:foxora/features/my_course/widgets/my_course_lesson_info.dart';
import 'package:foxora/features/my_course/widgets/my_course_up_next_check.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyCourseUpNextCard extends StatelessWidget {
  const MyCourseUpNextCard({required this.lessons, super.key});

  final List<MyCourseLesson> lessons;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            for (final (index, lesson) in lessons.indexed) ...[
              if (index > 0) const AppHairline(),
              AppPressArea(
                onTap: showDemoNotice,
                child: _LessonRow(lesson: lesson),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// A lecture's title over its length, with the "Up-Next" mark at the end of
// the next one.
class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.lesson});

  final MyCourseLesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: AppSpacing.s3,
      children: [
        Expanded(child: MyCourseLessonInfo(lesson: lesson)),
        if (lesson.isUpNext)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.s1Half,
            children: [
              const MyCourseUpNextCheck(),
              Text(
                AppStrings.myCourseUpNext.tr,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
