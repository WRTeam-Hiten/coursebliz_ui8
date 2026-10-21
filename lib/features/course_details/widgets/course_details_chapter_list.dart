// ────────────────────────────────────────────────────────────────
// CourseDetailsChapterList
// Figma's "Sections Container": one syllabus row per chapter (status dot,
// title, lecture/assessment counts, round play or lock button) joined by a
// dashed connector beside a hairline. The connector below an unlocked chapter
// is lit in the primary color; the rest of the track stays gray. A course has
// a handful of chapters inside its card, so they are laid out in a Column.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_chapter_row.dart';
import 'package:foxora/commons/widgets/app_step_connector.dart';
import 'package:foxora/core/data/models/course_details_chapter.dart';
import 'package:foxora/utils/tap_feedback.dart';

class CourseDetailsChapterList extends StatelessWidget {
  const CourseDetailsChapterList({required this.chapters, super.key});

  final List<CourseDetailsChapter> chapters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, chapter) in chapters.indexed) ...[
          if (index > 0)
            AppStepConnector.dashed(isLit: !chapters[index - 1].isLocked),
          AppChapterRow.syllabus(
            title: chapter.title,
            lectures: chapter.lectures,
            assessments: chapter.assessments,
            isLocked: chapter.isLocked,
            onTap: showDemoNotice,
          ),
        ],
      ],
    );
  }
}
