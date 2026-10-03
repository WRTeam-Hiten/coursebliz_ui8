// ────────────────────────────────────────────────────────────────
// MyCourseNowPlayingSection
// Figma's "Info Container": the playing lesson's header (assessment badge,
// title, "Playing Now", round expand button) over a low-surface card that
// lists the lessons, the first one marked "Up-Next". Collapsed (the Discussion
// tab) it is the header alone, its button pointing down and its badge's red dot
// gone.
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
  const MyCourseNowPlayingSection({
    super.key,
    required this.nowPlaying,
    this.isExpanded = true,
  });

  final MyCourseNowPlaying nowPlaying;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(title: nowPlaying.title, isExpanded: isExpanded),
        // The 14 gap travels with the card, so it goes when the card does.
        AnimatedSize(
          duration: ThemeConstants.selectionDuration,
          alignment: AlignmentDirectional.topStart,
          child: isExpanded
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: ThemeConstants.spacing14,
                  ),
                  child: _LessonsCard(lessons: nowPlaying.lessons),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.isExpanded});

  final String title;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        _AssessmentBadge(showDot: isExpanded),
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
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: AnimatedSwitcher(
              duration: ThemeConstants.selectionDuration,
              child: HomeSvgIcon(
                isExpanded
                    ? AssetsConstants.myCourseChevronUp
                    : AssetsConstants.myCourseChevronDown,
                key: ValueKey(isExpanded),
                size: ThemeConstants.iconSize18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// The assessment badge with its red dot on the top end corner. Figma's
// collapsed header hides the dot, so it fades out with the lesson list.
class _AssessmentBadge extends StatelessWidget {
  const _AssessmentBadge({required this.showDot});

  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: MyCourseConstants.assessmentIconSize,
      child: Stack(
        children: [
          const HomeSvgIcon(
            AssetsConstants.myCourseAssessment,
            size: MyCourseConstants.assessmentIconSize,
          ),
          PositionedDirectional(
            top: 0,
            end: 0,
            child: AnimatedOpacity(
              opacity: showDot ? 1 : 0,
              duration: ThemeConstants.selectionDuration,
              child: const SizedBox.square(
                dimension: MyCourseConstants.assessmentDotSize,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: MyCourseConstants.assessmentDot,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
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
