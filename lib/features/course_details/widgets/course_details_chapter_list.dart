// ────────────────────────────────────────────────────────────────
// CourseDetailsChapterList
// Figma's "Sections Container": one row per chapter (status dot, title,
// lecture/assessment counts, round action) joined by a dashed vertical
// connector beside a hairline. The connector below an unlocked chapter is lit
// in the primary color; the rest of the track stays gray.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/course_details_constants.dart';
import '../models/course_details_chapter.dart';

class CourseDetailsChapterList extends StatelessWidget {
  const CourseDetailsChapterList({super.key, required this.chapters});

  final List<CourseDetailsChapter> chapters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, chapter) in chapters.indexed) ...[
          if (index > 0) _Connector(isLit: !chapters[index - 1].isLocked),
          _ChapterRow(chapter: chapter),
        ],
      ],
    );
  }
}

class _ChapterRow extends StatelessWidget {
  const _ChapterRow({required this.chapter});

  final CourseDetailsChapter chapter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeSvgIcon(
          chapter.isLocked
              ? AssetsConstants.homeStatusIdle
              : AssetsConstants.homeStatusActive,
          size: CourseDetailsConstants.chapterStatusIconSize,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                chapter.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              _Counts(chapter: chapter),
            ],
          ),
        ),
        _Action(isLocked: chapter.isLocked),
      ],
    );
  }
}

// "12 Lectures | 3 Assessment": the divider stretches to the text's height,
// and the pair scales down on a narrow phone or a large text size instead of
// being cut off.
class _Counts extends StatelessWidget {
  const _Counts({required this.chapter});

  final CourseDetailsChapter chapter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: IntrinsicHeight(
        child: Row(
          spacing: ThemeConstants.spacing10,
          children: [
            Text(
              LabelKeys.homeLecturesCount.trParams({
                'count': '${chapter.lectures}',
              }),
              maxLines: 1,
              style: style,
            ),
            const VerticalDivider(
              width: ThemeConstants.dividerThickness,
              thickness: ThemeConstants.dividerThickness,
            ),
            Text(
              LabelKeys.homeAssessmentCount.trParams({
                'count': '${chapter.assessments}',
              }),
              maxLines: 1,
              style: style,
            ),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.isLocked});

  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isLocked ? colorScheme.surfaceContainerLow : colorScheme.primary,
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          CourseDetailsConstants.chapterActionPadding,
        ),
        child: HomeSvgIcon(
          isLocked
              ? AssetsConstants.myCourseLock
              : AssetsConstants.homeChapterPlay,
          size: ThemeConstants.iconSize18,
        ),
      ),
    );
  }
}

// Five short bars under the status dot, beside a hairline.
class _Connector extends StatelessWidget {
  const _Connector({required this.isLit});

  final bool isLit;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final barColor = isLit ? colorScheme.primary : colorScheme.surfaceContainer;

    return SizedBox(
      height: CourseDetailsConstants.connectorHeight,
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          SizedBox(
            width: CourseDetailsConstants.chapterStatusIconSize,
            child: Column(
              spacing: ThemeConstants.spacing2,
              children: [
                for (
                  var i = 0;
                  i < CourseDetailsConstants.connectorBarCount;
                  i++
                )
                  Expanded(
                    child: SizedBox(
                      width: CourseDetailsConstants.connectorBarWidth,
                      child: ColoredBox(color: barColor),
                    ),
                  ),
              ],
            ),
          ),
          const Expanded(child: Hairline()),
        ],
      ),
    );
  }
}
