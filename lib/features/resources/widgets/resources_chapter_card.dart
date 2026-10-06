// ────────────────────────────────────────────────────────────────
// ResourcesChapterCard
// Figma's "Chapter Vise Resources": a white card with the chapter's title and
// label (the current chapter or its ordinal), then its files with a hairline
// between each, 16 between the two groups and 12 between files.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/resources_constants.dart';
import '../models/resources_chapter.dart';
import 'resources_file_tile.dart';

class ResourcesChapterCard extends StatelessWidget {
  const ResourcesChapterCard({super.key, required this.chapter});

  final ResourcesChapter chapter;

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
          spacing: ThemeConstants.spacing16,
          children: [
            _Header(chapter: chapter),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing12,
              children: [
                for (var i = 0; i < chapter.files.length; i++) ...[
                  if (i > 0) const Hairline(),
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
            // Assignments & Quizzes' chapter icon (same shape), drawn in the
            // brand's primary as Figma shows it here for every chapter.
            HomeSvgIcon(
              AssetsConstants.assignmentsQuizzesChapter,
              size: ResourcesConstants.chapterIconWidth,
              height: ResourcesConstants.chapterIconHeight,
              color: colorScheme.primary,
            ),
            Text(
              chapter.isCurrent
                  ? LabelKeys.resourcesCurrentChapter.tr
                  : LabelKeys.resourcesChapterOrdinal.trParams({
                      'ordinal': chapter.ordinal!,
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
