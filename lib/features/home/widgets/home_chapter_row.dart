// ────────────────────────────────────────────────────────────────
// HomeChapterRow
// One chapter of a course in progress: its status dot, title, lectures and
// assessments, and the round play (active) or lock (idle) button. Shared by
// Home's "Keep it Up" card and My Learning's course cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import '../models/home_running_course.dart';
import 'home_step_divider.dart';
import 'home_svg_icon.dart';

class HomeChapterRow extends StatelessWidget {
  const HomeChapterRow({
    super.key,
    required this.chapter,
    this.statDividerHeight = HomeConstants.stepDividerHeight,
    this.onPlay,
  });

  final HomeChapter chapter;

  // The divider between the lectures and assessments counts.
  final double statDividerHeight;

  // Makes the round play button tappable; left out, it is drawn static as in
  // Home's card. A locked chapter's button stays still either way.
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );
    final active = chapter.isActive;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeSvgIcon(
          active
              ? AssetsConstants.homeStatusActive
              : AssetsConstants.homeStatusIdle,
          size: HomeConstants.chapterStatusIconSize,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                chapter.title,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              // Fits as drawn on phones from 360dp; a narrower one, or a larger
              // text size, scales it down rather than overflowing.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                  spacing: ThemeConstants.spacing10,
                  children: [
                    Text(
                      LabelKeys.homeLecturesCount.trParams({
                        'count': '${chapter.lectures}',
                      }),
                      style: statStyle,
                    ),
                    HomeStepDivider(height: statDividerHeight),
                    Text(
                      LabelKeys.homeAssessmentCount.trParams({
                        'count': '${chapter.assessments}',
                      }),
                      style: statStyle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        _ChapterAction(
          active: active,
          color: active ? colorScheme.primary : colorScheme.surfaceContainerLow,
          onTap: active ? onPlay : null,
        ),
      ],
    );
  }
}

// The round play or lock button. With a tap handler the ink sits inside the
// fill, so a tappable button keeps the exact geometry of a static one.
class _ChapterAction extends StatelessWidget {
  const _ChapterAction({
    required this.active,
    required this.color,
    required this.onTap,
  });

  final bool active;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final icon = Padding(
      padding: const EdgeInsetsDirectional.all(
        HomeConstants.chapterActionPadding,
      ),
      child: HomeSvgIcon(
        active
            ? AssetsConstants.homeChapterPlay
            : AssetsConstants.homeChapterLocked,
        size: HomeConstants.chapterActionIconSize,
      ),
    );
    final fill = DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: onTap == null
          ? icon
          : Material(
              type: MaterialType.transparency,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(onTap: onTap, child: icon),
            ),
    );

    return onTap == null
        ? fill
        : SpringPress(
            pressedScale: ThemeConstants.pressScaleRound,
            child: fill,
          );
  }
}
