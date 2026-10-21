// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesChapterCard
// Figma's "Assignment Section": a white card with the chapter's title and
// label (the current chapter or its number), a hairline, then its tasks, all
// 12 apart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/assignments_quizzes/constants/assignments_quizzes_constants.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_chapter.dart';
import 'package:foxora/features/assignments_quizzes/widgets/assignments_quizzes_task_tile.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesChapterCard extends StatelessWidget {
  const AssignmentsQuizzesChapterCard({required this.chapter, super.key});

  final AssignmentsQuizzesChapter chapter;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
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
            _Header(chapter: chapter),
            const AppHairline(),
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
      spacing: AppSpacing.s1,
      children: [
        Text(
          chapter.title,
          style: theme.textTheme.titleSmall?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1,
          children: [
            // One icon in two colors: the brand's primary for the current
            // chapter, on-surface for the rest.
            AppIcon(
              AppAssets.assignmentsQuizzesChapter,
              size: AssignmentsQuizzesConstants.chapterIconWidth,
              height: AssignmentsQuizzesConstants.chapterIconHeight,
              color: chapter.isCurrent
                  ? colorScheme.primary
                  : colorScheme.onSurface,
            ),
            Text(
              chapter.isCurrent
                  ? AppStrings.assignmentsQuizzesCurrentChapter.tr
                  : AppStrings.assignmentsQuizzesChapterNumber.trParams({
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
