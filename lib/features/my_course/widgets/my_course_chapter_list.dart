// ────────────────────────────────────────────────────────────────
// MyCourseChapterList
// Figma's "Sections Container": one row per chapter (status dot, title,
// lecture/assessment counts, round action) joined by a dashed vertical
// connector beside a hairline. A completed chapter lights the connector
// below it in the primary color; the rest of the track stays gray.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_chapter.dart';
import 'my_course_chapter_sheet.dart';
import 'my_course_check_icon.dart';
import '../../../commons/widgets/hairline.dart';

class MyCourseChapterList extends StatelessWidget {
  const MyCourseChapterList({super.key, required this.chapters});

  final List<MyCourseChapter> chapters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, chapter) in chapters.indexed) ...[
          if (index > 0)
            _Connector(
              isLit:
                  chapters[index - 1].status == MyCourseChapterStatus.completed,
            ),
          _ChapterRow(chapter: chapter),
        ],
      ],
    );
  }
}

class _ChapterRow extends StatelessWidget {
  const _ChapterRow({required this.chapter});

  final MyCourseChapter chapter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeSvgIcon(
          chapter.status == MyCourseChapterStatus.locked
              ? AssetsConstants.homeStatusIdle
              : AssetsConstants.homeStatusActive,
          size: MyCourseConstants.chapterStatusIconSize,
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
        _Action(
          status: chapter.status,
          onTap: switch (chapter.details) {
            final details? => () => MyCourseChapterSheet.show(
              title: chapter.title,
              details: details,
            ),
            null => null,
          },
        ),
      ],
    );
  }
}

// "12 Lectures | 3 Assessment": the divider stretches to the text's height.
class _Counts extends StatelessWidget {
  const _Counts({required this.chapter});

  final MyCourseChapter chapter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return IntrinsicHeight(
      child: Row(
        spacing: ThemeConstants.spacing10,
        children: [
          Flexible(
            child: Text(
              LabelKeys.homeLecturesCount.trParams({
                'count': '${chapter.lectures}',
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          const VerticalDivider(
            width: ThemeConstants.dividerThickness,
            thickness: ThemeConstants.dividerThickness,
          ),
          Flexible(
            child: Text(
              LabelKeys.homeAssessmentCount.trParams({
                'count': '${chapter.assessments}',
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}

// The chapter's round button; it opens the Chapter Details sheet when the
// chapter has details to show.
class _Action extends StatelessWidget {
  const _Action({required this.status, required this.onTap});

  final MyCourseChapterStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (color, icon) = switch (status) {
      MyCourseChapterStatus.completed => (
        colorScheme.primaryContainer,
        const MyCourseCheckIcon.chapter(),
      ),
      MyCourseChapterStatus.inProgress => (
        colorScheme.primary,
        const HomeSvgIcon(
          AssetsConstants.homeChapterPlay,
          size: ThemeConstants.iconSize18,
        ),
      ),
      MyCourseChapterStatus.locked => (
        colorScheme.surfaceContainerLow,
        const HomeSvgIcon(
          AssetsConstants.myCourseLock,
          size: ThemeConstants.iconSize18,
        ),
      ),
    };

    // The ink sits inside the fill, so a tappable button keeps the exact
    // geometry of a static one.
    return DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(
              MyCourseConstants.chapterActionPadding,
            ),
            child: icon,
          ),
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
      height: MyCourseConstants.connectorHeight,
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          SizedBox(
            width: MyCourseConstants.chapterStatusIconSize,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < MyCourseConstants.connectorBarCount; i++)
                  SizedBox(
                    width: MyCourseConstants.connectorBarWidth,
                    height: MyCourseConstants.connectorBarHeight,
                    child: ColoredBox(color: barColor),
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
