// ────────────────────────────────────────────────────────────────
// ResourcesChapterCard
// Figma's "Chapter Vise Resources": a white card with the chapter's title and
// label (the current chapter or its ordinal), then its files with a hairline
// between each, 16 between the two groups and 12 between files.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/resources/constants/resources_constants.dart';
import 'package:foxora/features/resources/models/resources_chapter.dart';
import 'package:foxora/features/resources/models/resources_formatter.dart';
import 'package:foxora/features/resources/widgets/resources_file_tile.dart';
import 'package:get/get.dart';

class ResourcesChapterCard extends StatelessWidget {
  const ResourcesChapterCard({required this.chapter, super.key});

  final ResourcesChapter chapter;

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
          spacing: AppSpacing.s4,
          children: [
            _Header(chapter: chapter),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s3,
              children: [
                for (var i = 0; i < chapter.files.length; i++) ...[
                  if (i > 0) const AppHairline(),
                  ResourcesFileTile(file: chapter.files[i]),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.chapter});

  final ResourcesChapter chapter;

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
            // Assignments & Quizzes' chapter icon (same shape), drawn in the
            // brand's primary as Figma shows it here for every chapter.
            AppIcon(
              AppAssets.assignmentsQuizzesChapter,
              size: ResourcesConstants.chapterIconWidth,
              height: ResourcesConstants.chapterIconHeight,
              color: colorScheme.primary,
            ),
            Text(
              chapter.isCurrent
                  ? AppStrings.resourcesCurrentChapter.tr
                  : AppStrings.resourcesChapterOrdinal.trParams({
                      'ordinal': ResourcesFormatter.ordinal(chapter.number),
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
