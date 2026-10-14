// ────────────────────────────────────────────────────────────────
// MyCourseChapterSheet
// Figma's "Chapter Details" bottom sheet, opened by a chapter's round button on
// the My Progress tab: the chapter's book badge, title and "6 Lectures |
// 1 Assessment" over its lectures (play button, title and duration, a hairline
// between each), and the Free Preview and Enroll Now pills on their own bar at
// the foot. The close button and both pills close it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/info_divider.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_action_pills.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_chapter_details.dart';
import '../models/my_course_lesson.dart';

class MyCourseChapterSheet extends StatelessWidget {
  const MyCourseChapterSheet({
    super.key,
    required this.title,
    required this.details,
  });

  final String title;
  final MyCourseChapterDetails details;

  static void show({
    required String title,
    required MyCourseChapterDetails details,
  }) {
    SpringBottomSheet.show(
      MyCourseChapterSheet(title: title, details: details),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        // As high as Figma's frame, plus the system navigation inset, which the
        // bottom bar's own background covers.
        child: SizedBox(
          height: MyCourseConstants.chapterSheetHeight + bottomInset,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceBright,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(ThemeConstants.radius24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Heading(title: title, details: details),
                Expanded(child: _Lessons(lessons: details.lessons)),
                SheetBottomAction(
                  boxShadow: SheetBottomAction.softShadow(colorScheme),
                  child: CourseDetailsActionPills(
                    onFreePreview: Get.back,
                    onEnrollNow: Get.back,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the chapter and the close button 10
// apart, the close button at the top.
class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.details});

  final String title;
  final MyCourseChapterDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing10,
        children: [
          Expanded(
            child: Row(
              spacing: ThemeConstants.spacing16,
              children: [
                const _BookBadge(),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: ThemeConstants.spacing4,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      _Counts(details: details),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SheetCloseButton(),
        ],
      ),
    );
  }
}

// Figma's "Icon": the book on a rounded low surface, 12 of padding.
class _BookBadge extends StatelessWidget {
  const _BookBadge();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius12),
      ),
      child: const Padding(
        padding: EdgeInsetsDirectional.all(ThemeConstants.spacing12),
        child: HomeSvgIcon(
          AssetsConstants.courseDetailsStatChapters,
          size: ThemeConstants.iconSize24,
        ),
      ),
    );
  }
}

// "6 Lectures | 1 Assessment": the divider stretches to the text's height. A
// line that does not fit (a narrow phone, a large text size) scales down.
class _Counts extends StatelessWidget {
  const _Counts({required this.details});

  final MyCourseChapterDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing10,
          children: [
            Text(
              LabelKeys.homeLecturesCount.trParams({
                'count': '${details.lectures}',
              }),
              style: style,
            ),
            const InfoDivider(),
            Text(
              LabelKeys.homeAssessmentCount.trParams({
                'count': '${details.assessments}',
              }),
              style: style,
            ),
          ],
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding, the lectures and their dividers 12 apart. It
// scrolls when a short screen leaves it too little room.
class _Lessons extends StatelessWidget {
  const _Lessons({required this.lessons});

  final List<MyCourseLesson> lessons;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          for (final (index, lesson) in lessons.indexed) ...[
            if (index > 0) const _LessonDivider(),
            PressArea(
              onTap: pressOnly,
              child: _LessonItem(lesson: lesson),
            ),
          ],
        ],
      ),
    );
  }
}

// Figma's "Lecture item": a round play button, then the title over the
// duration.
class _LessonItem extends StatelessWidget {
  const _LessonItem({required this.lesson});

  final MyCourseLesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            shape: BoxShape.circle,
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: HomeSvgIcon(
              AssetsConstants.allInstructorsPlay,
              size: ThemeConstants.iconSize18,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing4,
            children: [
              Text(
                lesson.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: ThemeConstants.spacing4,
                children: [
                  const HomeSvgIcon(
                    AssetsConstants.homeTimer,
                    size: ThemeConstants.iconSize16,
                  ),
                  Text(
                    lesson.duration,
                    maxLines: 1,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Figma's 290 wide divider between two lectures. The Align lets it be narrower
// than the stretched column; it never grows past the row on a narrow phone.
class _LessonDivider extends StatelessWidget {
  const _LessonDivider();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: AlignmentDirectional.centerStart,
      child: SizedBox(
        width: MyCourseConstants.lessonDividerWidth,
        child: Hairline(),
      ),
    );
  }
}
