// ────────────────────────────────────────────────────────────────
// HomeRunningCourseSection
// Gray panel: "Keep it Up" heading (no View All) > the in-progress
// course card (thumbnail/stats, 2 chapters, Start Learning)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import '../models/home_running_course.dart';
import 'home_card.dart';
import 'home_icon_label.dart';
import 'home_section.dart';
import 'home_svg_icon.dart';
import 'home_text_action.dart';
import 'home_thumbnail.dart';

class HomeRunningCourseSection extends StatelessWidget {
  const HomeRunningCourseSection({super.key, required this.course});

  final HomeRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: LabelKeys.homeKeepItUp.tr,
      showViewAll: false,
      child: _RunningCourseCard(course: course),
    );
  }
}

class _RunningCourseCard extends StatelessWidget {
  const _RunningCourseCard({required this.course});

  final HomeRunningCourse course;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          _CourseInfo(course: course),
          const _Hairline(),
          Column(
            children: [
              for (final (index, chapter) in course.chapters.indexed) ...[
                if (index > 0) const _ProgressConnector(),
                _ChapterRow(chapter: chapter),
              ],
            ],
          ),
          const _Hairline(),
          HomeTextAction(
            label: LabelKeys.homeStartLearning.tr,
            icon: AssetsConstants.homeStartLearningArrow,
          ),
        ],
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: ThemeConstants.hairlineThickness,
      thickness: ThemeConstants.hairlineThickness,
    );
  }
}

class _StepDivider extends StatelessWidget {
  const _StepDivider();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: HomeConstants.stepDividerHeight,
      child: VerticalDivider(
        width: ThemeConstants.dividerThickness,
        thickness: ThemeConstants.dividerThickness,
      ),
    );
  }
}

class _CourseInfo extends StatelessWidget {
  const _CourseInfo({required this.course});

  final HomeRunningCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurface,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing16,
      children: [
        HomeThumbnail(
          asset: course.imageAsset,
          size: HomeConstants.runningThumbSize,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing8,
            children: [
              Text(
                course.title,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              // Fits as drawn on phones from 360dp; a narrower one scales it
              // down rather than overflowing.
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                  spacing: ThemeConstants.spacing12,
                  children: [
                    HomeIconLabel(
                      icon: AssetsConstants.homeBook,
                      label: LabelKeys.homeChaptersProgress.trParams({
                        'current': '${course.completedChapters}',
                        'total': '${course.totalChapters}',
                      }),
                      style: statStyle,
                      spacing: ThemeConstants.spacing6,
                    ),
                    const _StepDivider(),
                    HomeIconLabel(
                      icon: AssetsConstants.homeSmallTimer,
                      label: LabelKeys.homeHoursLeft.trParams({
                        'count': '${course.hoursLeft}',
                      }),
                      style: statStyle,
                      spacing: ThemeConstants.spacing6,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ChapterRow extends StatelessWidget {
  const _ChapterRow({required this.chapter});

  final HomeChapter chapter;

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
              Row(
                spacing: ThemeConstants.spacing10,
                children: [
                  Text(
                    LabelKeys.homeLecturesCount.trParams({
                      'count': '${chapter.lectures}',
                    }),
                    style: statStyle,
                  ),
                  const _StepDivider(),
                  Text(
                    LabelKeys.homeAssessmentCount.trParams({
                      'count': '${chapter.assessments}',
                    }),
                    style: statStyle,
                  ),
                ],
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

// The dashed vertical connector + horizontal rule between the two chapter
// rows (Figma: 5 short primary-colored bars beside a hairline divider).
class _ProgressConnector extends StatelessWidget {
  const _ProgressConnector();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: HomeConstants.connectorHeight,
      child: Row(
        children: [
          SizedBox(
            width: HomeConstants.chapterStatusIconSize,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < HomeConstants.connectorBarCount; i++)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(
                        HomeConstants.connectorBarRadius,
                      ),
                    ),
                    child: const SizedBox(
                      width: HomeConstants.connectorBarWidth,
                      height: HomeConstants.connectorBarHeight,
                    ),
                  ),
              ],
            ),
          ),
          const Expanded(child: _Hairline()),
        ],
      ),
    );
  }
}
