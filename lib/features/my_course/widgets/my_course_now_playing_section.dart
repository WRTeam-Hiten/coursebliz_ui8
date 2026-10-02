// ────────────────────────────────────────────────────────────────
// MyCourseNowPlayingSection
// Figma's "Info Container": the playing lesson's header (assessment badge,
// title, "Playing Now", round expand button) over a low-surface card that
// lists the lessons, the first one marked "Up-Next".
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_lesson.dart';
import '../models/my_course_now_playing.dart';
import 'my_course_check_icon.dart';
import '../../../commons/widgets/hairline.dart';

class MyCourseNowPlayingSection extends StatelessWidget {
  const MyCourseNowPlayingSection({super.key, required this.nowPlaying});

  final MyCourseNowPlaying nowPlaying;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing14,
      children: [
        _Header(title: nowPlaying.title),
        _LessonsCard(lessons: nowPlaying.lessons),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        const HomeSvgIcon(
          AssetsConstants.myCourseAssessment,
          size: MyCourseConstants.assessmentIconSize,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing6,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: ThemeConstants.spacing4,
                children: [
                  const HomeSvgIcon(
                    AssetsConstants.myCoursePlayingTimer,
                    size: MyCourseConstants.playingTimerWidth,
                    height: MyCourseConstants.playingTimerHeight,
                  ),
                  Text(
                    LabelKeys.myCoursePlayingNow.tr,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colorScheme.surfaceContainerLow,
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: HomeSvgIcon(
              AssetsConstants.myCourseChevronUp,
              size: ThemeConstants.iconSize18,
            ),
          ),
        ),
      ],
    );
  }
}

class _LessonsCard extends StatelessWidget {
  const _LessonsCard({required this.lessons});

  final List<MyCourseLesson> lessons;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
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
            for (final (index, lesson) in lessons.indexed) ...[
              if (index > 0) const Hairline(),
              _LessonRow(lesson: lesson),
            ],
          ],
        ),
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({required this.lesson});

  final MyCourseLesson lesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing4,
            children: [
              Text(
                lesson.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: ThemeConstants.spacing4,
                children: [
                  const HomeSvgIcon(
                    AssetsConstants.homeTimer,
                    size: ThemeConstants.iconSize16,
                  ),
                  Text(
                    lesson.duration,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (lesson.isUpNext)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: ThemeConstants.spacing6,
            children: [
              const MyCourseCheckIcon.upNext(),
              Text(
                LabelKeys.myCourseUpNext.tr,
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
