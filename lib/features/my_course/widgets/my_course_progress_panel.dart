// ────────────────────────────────────────────────────────────────
// MyCourseProgressPanel
// Figma's bottom "Actions Container": a white panel under a hairline top
// border, holding the tab strip, the chapter list and the footer line, 20
// apart on 16 padding. The border and fill run edge to edge; the content is
// capped to the tablet width.
//
// The panel adds the system navigation inset to its own bottom padding, so
// the fill reaches the screen's bottom edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/my_course_chapter.dart';
import 'my_course_chapter_list.dart';
import 'my_course_tabs.dart';

class MyCourseProgressPanel extends StatelessWidget {
  const MyCourseProgressPanel({super.key, required this.chapters});

  final List<MyCourseChapter> chapters;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
      ),
      child: HomeContentWidth(
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing20,
            children: [
              const MyCourseTabs(),
              MyCourseChapterList(chapters: chapters),
              const _Footer(),
            ],
          ),
        ),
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
