// ────────────────────────────────────────────────────────────────
// MyCourseNowPlayingSection
// Figma's "Info Container": the playing lesson's header (assessment badge,
// title, "Playing Now", round expand button) over a low-surface card that
// lists the lessons, the first one marked "Up-Next". Collapsed it is the header
// alone, its button pointing down and its badge's red dot gone. The round
// button toggles between the two.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../commons/widgets/spring_builder.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/spring_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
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
    required this.onToggle,
    this.isExpanded = true,
  });

  final MyCourseNowPlaying nowPlaying;
  final VoidCallback onToggle;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Header(
          title: nowPlaying.title,
          isExpanded: isExpanded,
          onToggle: onToggle,
        ),
        // The 14 gap travels with the card, so it goes when the card does.
        _Collapsible(
          isExpanded: isExpanded,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              top: ThemeConstants.spacing14,
            ),
            child: _LessonsCard(lessons: nowPlaying.lessons),
          ),
        ),
      ],
    );
  }
}

// Wipes its child open and shut from the top edge, so the card stays in view
// all the way down instead of vanishing before the space under it has closed.
// The height runs on a spring that settles a hair past full (so the section
// seems to land) and the card fades on a calmer one. Once shut the child leaves
// the tree.
class _Collapsible extends StatelessWidget {
  const _Collapsible({required this.isExpanded, required this.child});

  final bool isExpanded;
  final Widget child;

  // How close to its end the height must be to count as shut or fully open.
  static const double _settled = 0.002;

  @override
  Widget build(BuildContext context) {
    final target = isExpanded ? 1.0 : 0.0;

    return SpringBuilder(
      target: target,
      spring: SpringConstants.effectsDefault,
      child: child,
      builder: (context, opacity, child) => SpringBuilder(
        target: target,
        spring: SpringConstants.spatialDefault,
        child: child,
        builder: (context, openness, child) {
          if (!isExpanded && openness < _settled) {
            return const SizedBox(width: double.infinity);
          }

          final content = Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: child,
          );
          if (isExpanded && (openness - 1).abs() < _settled) return content;

          return ClipRect(
            child: Align(
              alignment: AlignmentDirectional.topStart,
              heightFactor: math.max(0, openness),
              child: content,
            ),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.isExpanded,
    required this.onToggle,
  });

  final String title;
  final bool isExpanded;
  final VoidCallback onToggle;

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
        _ToggleButton(isExpanded: isExpanded, onTap: onToggle),
      ],
    );
  }
}

// The round button: the chevron points up while the lessons are open and down
// while they are closed. It turns half a turn as the list opens or shuts, on a
// quick spring that swings it a few degrees past before it settles; a turn, not
// a flip over its axis, so the arrow never goes edge-on and vanishes half way.
class _ToggleButton extends StatelessWidget {
  const _ToggleButton({required this.isExpanded, required this.onTap});

  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return Tooltip(
      message: isExpanded
          ? localizations.expandedIconTapHint
          : localizations.collapsedIconTapHint,
      child: SpringPress.builder(
        pressedScale: ThemeConstants.pressScaleRound,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: SpringBuilder(
              target: isExpanded ? 0.5 : 0,
              spring: SpringConstants.spatialFast,
              builder: (context, turns, icon) =>
                  Transform.rotate(angle: turns * 2 * math.pi, child: icon),
              child: const HomeSvgIcon(
                AssetsConstants.myCourseChevronDown,
                size: ThemeConstants.iconSize18,
              ),
            ),
          ),
        ),
        builder: (context, pressAmount, inkWell) => Material(
          color: SpringPress.pressedFill(
            Theme.of(context).colorScheme.surfaceContainerLow,
            pressAmount,
          ),
          animationDuration: Duration.zero,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: inkWell,
        ),
      ),
    );
  }
}

// The assessment badge with its red dot on the top end corner. Tapping it
// opens Assignments & Quizzes. Figma's collapsed header hides the dot, so it
// fades out with the lesson list.
class _AssessmentBadge extends StatelessWidget {
  const _AssessmentBadge({required this.showDot});

  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: LabelKeys.assignmentsQuizzesTitle.tr,
      child: SpringPress(
        pressedScale: ThemeConstants.pressScaleRound,
        child: SizedBox.square(
          dimension: MyCourseConstants.assessmentIconSize,
          child: Stack(
            children: [
              const HomeSvgIcon(
                AssetsConstants.myCourseAssessment,
                size: MyCourseConstants.assessmentIconSize,
              ),
              // Over the badge, not under it: its own fill would hide a ripple
              // drawn beneath.
              Positioned.fill(
                child: Material(
                  type: MaterialType.transparency,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => Get.toNamed(AppRoutes.assignmentsQuizzes),
                  ),
                ),
              ),
              PositionedDirectional(
                top: 0,
                end: 0,
                // The dot is part of the badge, so a tap on it opens the page.
                child: IgnorePointer(
                  child: SpringBuilder(
                    target: showDot ? 1 : 0,
                    spring: SpringConstants.effectsDefault,
                    builder: (context, opacity, dot) =>
                        Opacity(opacity: opacity.clamp(0.0, 1.0), child: dot),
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
              ),
            ],
          ),
        ),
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
              PressArea(
                onTap: pressOnly,
                child: _LessonRow(lesson: lesson),
              ),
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
