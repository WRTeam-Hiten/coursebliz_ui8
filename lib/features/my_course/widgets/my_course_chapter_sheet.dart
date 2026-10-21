// ────────────────────────────────────────────────────────────────
// MyCourseChapterSheet
// Figma's "Chapter Details" bottom sheet, opened by a chapter's round button
// on the My Progress tab.
// Layout: heading (book badge, chapter title, "6 Lectures | 1 Assessment",
// close button) → the chapter's lectures (scrolling) → Free Preview and
// Enroll Now pills on their own bar at the foot.
// The white sheet is 24 round at the top and as high as its content, at most
// Figma's 544 frame plus the system navigation inset (which the bottom bar's
// own background covers), and never taller than the screen below the status
// bar, so it fits a phone on its side. Free Preview closes it and shows the
// demo notice; Enroll Now closes it and opens the course's checkout.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_course_actions.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_chapter_details.dart';
import 'package:foxora/features/my_course/widgets/my_course_chapter_lessons.dart';
import 'package:foxora/features/my_course/widgets/my_course_chapter_sheet_heading.dart';
import 'package:foxora/utils/tap_feedback.dart';

class MyCourseChapterSheet extends StatelessWidget {
  const MyCourseChapterSheet({
    required this.title,
    required this.details,
    required this.course,
    super.key,
  });

  final String title;
  final MyCourseChapterDetails details;

  // The course Enroll Now checks out.
  final Course course;

  /// Shows the sheet for the chapter [title] of [course]; completes when it is
  /// closed.
  static Future<void> show({
    required String title,
    required MyCourseChapterDetails details,
    required Course course,
  }) {
    return AppBottomSheet.show<void>(
      MyCourseChapterSheet(title: title, details: details, course: course),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final padding = MediaQuery.paddingOf(context);
    final maxHeight = math.min(
      MyCourseConstants.chapterSheetMaxHeight + padding.bottom,
      MediaQuery.sizeOf(context).height - padding.top,
    );

    void freePreview() {
      Navigator.of(context).pop();
      showDemoNotice();
    }

    void enrollNow() {
      Navigator.of(context).pop();
      unawaited(AppNavigator.openCheckout(course));
    }

    return AppContentWidth(
      shrinkWrapHeight: true,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceBright,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xxl),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyCourseChapterSheetHeading(title: title, details: details),
              Flexible(
                child: MyCourseChapterLessons(lessons: details.lessons),
              ),
              AppSheetBottomAction(
                boxShadow: AppSheetBottomAction.softShadow(colorScheme),
                child: AppCourseActions(
                  onFreePreview: freePreview,
                  onEnrollNow: enrollNow,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
