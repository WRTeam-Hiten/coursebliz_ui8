// ────────────────────────────────────────────────────────────────
// MyCourseChapterList
// Figma's "Sections Container": one tracked chapter row per chapter (status
// dot, title, lecture/assessment counts, round check, play or lock button)
// joined by a dashed connector beside a hairline. A completed chapter lights
// the connector below it in the primary color; the rest of the track stays
// gray. A chapter with lectures to list opens the Chapter Details sheet from
// its round button. A course has a handful of chapters inside the panel, so
// they are laid out in a Column.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_chapter_row.dart';
import 'package:foxora/commons/widgets/app_step_connector.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/my_course/models/my_course_chapter.dart';
import 'package:foxora/features/my_course/widgets/my_course_chapter_sheet.dart';

class MyCourseChapterList extends StatelessWidget {
  const MyCourseChapterList({
    required this.chapters,
    required this.course,
    super.key,
  });

  final List<MyCourseChapter> chapters;

  // The course the chapters belong to (the sheet's Enroll Now checks it out).
  final Course course;

  static AppChapterStatus _status(MyCourseChapterStatus status) =>
      switch (status) {
        MyCourseChapterStatus.completed => AppChapterStatus.completed,
        MyCourseChapterStatus.inProgress => AppChapterStatus.inProgress,
        MyCourseChapterStatus.locked => AppChapterStatus.locked,
      };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, chapter) in chapters.indexed) ...[
          if (index > 0)
            AppStepConnector.dashed(
              isLit:
                  chapters[index - 1].status == MyCourseChapterStatus.completed,
            ),
          AppChapterRow.tracked(
            title: chapter.title,
            lectures: chapter.lectures,
            assessments: chapter.assessments,
            status: _status(chapter.status),
            onTap: switch (chapter.details) {
              final details? => () => unawaited(
                MyCourseChapterSheet.show(
                  title: chapter.title,
                  details: details,
                  course: course,
                ),
              ),
              null => null,
            },
          ),
        ],
      ],
    );
  }
}
