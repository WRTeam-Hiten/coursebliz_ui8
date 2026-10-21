// ────────────────────────────────────────────────────────────────
// MyCourseProgressTab
// The "My Progress" tab: the chapter list and the footer line, 20 apart
// (and 20 under the tab strip).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_footer_note.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/models/my_course_chapter.dart';
import 'package:foxora/features/my_course/widgets/my_course_chapter_list.dart';
import 'package:get/get.dart';

class MyCourseProgressTab extends StatelessWidget {
  const MyCourseProgressTab({
    required this.chapters,
    required this.course,
    super.key,
  });

  final List<MyCourseChapter> chapters;
  final Course course;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.s5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s5,
        children: [
          MyCourseChapterList(chapters: chapters, course: course),
          AppFooterNote(label: AppStrings.myCourseFooter.tr),
        ],
      ),
    );
  }
}
