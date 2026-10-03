// ────────────────────────────────────────────────────────────────
// MyCourseProgressTab
// The "My Progress" tab: the chapter list and the footer line, 20 apart
// (and 20 under the tab strip).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../models/my_course_chapter.dart';
import 'my_course_chapter_list.dart';

class MyCourseProgressTab extends StatelessWidget {
  const MyCourseProgressTab({super.key, required this.chapters});

  final List<MyCourseChapter> chapters;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: ThemeConstants.spacing20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing20,
        children: [
          MyCourseChapterList(chapters: chapters),
          const _Footer(),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: ThemeConstants.spacing16,
      ),
      child: Text(
        LabelKeys.myCourseFooter.tr,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
