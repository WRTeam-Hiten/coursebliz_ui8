// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesChapterCard
// Figma's "Assignment Section": a white card with the chapter's title and
// label (the current chapter or its number), a hairline, then its tasks, all
// 12 apart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/assignments_quizzes_constants.dart';
import '../models/assignments_quizzes_chapter.dart';
import 'assignments_quizzes_task_tile.dart';

class AssignmentsQuizzesChapterCard extends StatelessWidget {
  const AssignmentsQuizzesChapterCard({super.key, required this.chapter});

  final AssignmentsQuizzesChapter chapter;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
          vertical: ThemeConstants.spacing12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            _Header(chapter: chapter),
            const Hairline(),
            for (final task in chapter.tasks)
              AssignmentsQuizzesTaskTile(task: task),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.chapter});

  final AssignmentsQuizzesChapter chapter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing4,
      children: [
        Text(
          chapter.title,
          style: theme.textTheme.titleSmall?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: ThemeConstants.spacing4,
          children: [
            // One icon in two colors: the brand's primary for the current
            // chapter, on-surface for the rest.
            HomeSvgIcon(
              AssetsConstants.assignmentsQuizzesChapter,
              size: AssignmentsQuizzesConstants.chapterIconWidth,
              height: AssignmentsQuizzesConstants.chapterIconHeight,
              color: chapter.isCurrent
                  ? colorScheme.primary
                  : colorScheme.onSurface,
            ),
            Text(
              chapter.isCurrent
                  ? LabelKeys.assignmentsQuizzesCurrentChapter.tr
                  : LabelKeys.assignmentsQuizzesChapterNumber.trParams({
                      'number': '${chapter.number}',
                    }),
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
