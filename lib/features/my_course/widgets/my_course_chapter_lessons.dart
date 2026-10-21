// ────────────────────────────────────────────────────────────────
// MyCourseChapterLessons
// Figma's "Body" on the Chapter Details sheet: a lazy list of the chapter's
// lectures on 16 padding, each a round play button beside the title over the
// length, with a hairline 12 below one lecture and 12 above the next. It
// takes as much height as its lectures need and scrolls when the sheet has
// less room.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';
import 'package:foxora/features/my_course/widgets/my_course_lesson_info.dart';
import 'package:foxora/utils/tap_feedback.dart';

class MyCourseChapterLessons extends StatelessWidget {
  const MyCourseChapterLessons({required this.lessons, super.key});

  final List<MyCourseLesson> lessons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      itemCount: lessons.length,
      separatorBuilder: (context, index) => const Padding(
        padding: EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s3),
        child: _LessonDivider(),
      ),
      itemBuilder: (context, index) => AppPressArea(
        onTap: showDemoNotice,
        child: _LessonItem(lesson: lessons[index]),
      ),
    );
  }
}

// Figma's "Lecture item": a round play button, then the title over the
// length.
class _LessonItem extends StatelessWidget {
  const _LessonItem({required this.lesson});

  final MyCourseLesson lesson;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s3,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            shape: BoxShape.circle,
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(AppSpacing.s2),
            child: AppIcon(
              AppAssets.allInstructorsPlay,
              size: AppIconSize.s18,
            ),
          ),
        ),
        Expanded(child: MyCourseLessonInfo(lesson: lesson)),
      ],
    );
  }
}

// The hairline between two lectures, stopping short of the row's end as
// Figma's 290 wide divider does under its 358 wide rows.
class _LessonDivider extends StatelessWidget {
  const _LessonDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsetsDirectional.only(
        end: MyCourseConstants.lessonDividerEndInset,
      ),
      child: AppHairline(),
    );
  }
}
