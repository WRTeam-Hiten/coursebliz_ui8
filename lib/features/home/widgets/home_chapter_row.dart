// ────────────────────────────────────────────────────────────────
// HomeChapterRow
// One chapter of a course in progress: its status dot, title, lectures and
// assessments, and the round play (active) or lock (idle) button. Shared by
// Home's "Keep it Up" card and My Learning's course cards.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
  });

  final HomeChapter chapter;

  // The divider between the lectures and assessments counts.
  final double statDividerHeight;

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
        DecoratedBox(
          decoration: BoxDecoration(
            color: active
                ? colorScheme.primary
                : colorScheme.surfaceContainerLow,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(
              HomeConstants.chapterActionPadding,
            ),
            child: HomeSvgIcon(
              active
                  ? AssetsConstants.homeChapterPlay
                  : AssetsConstants.homeChapterLocked,
              size: HomeConstants.chapterActionIconSize,
            ),
          ),
        ),
      ],
    );
  }
}
