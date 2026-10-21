// ────────────────────────────────────────────────────────────────
// MyCourseNowPlayingSection
// Figma's "Info Container".
// Layout: the playing lesson's header (assessment badge, title, "Playing
// Now", round expand button) → 14 → a low-surface card listing the lectures
// lined up behind it, the first one marked "Up-Next". Collapsed it is the
// header alone, its button pointing down and its badge's red dot gone. The
// round button toggles between the two; the header row answers taps 44 high
// so its 34 buttons' grown tap targets reach past its edges.
// Local state: none (the screen owns whether the list is open).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_now_playing.dart';
import 'package:foxora/features/my_course/widgets/my_course_assessment_badge.dart';
import 'package:foxora/features/my_course/widgets/my_course_collapsible.dart';
import 'package:foxora/features/my_course/widgets/my_course_lessons_toggle.dart';
import 'package:foxora/features/my_course/widgets/my_course_up_next_card.dart';
import 'package:get/get.dart';

class MyCourseNowPlayingSection extends StatelessWidget {
  const MyCourseNowPlayingSection({
    required this.nowPlaying,
    required this.onToggle,
    super.key,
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
        AppTapTarget(
          child: _Header(
            title: nowPlaying.title,
            isExpanded: isExpanded,
            onToggle: onToggle,
          ),
        ),
        // The 14 gap travels with the card, so it goes when the card does.
        MyCourseCollapsible(
          isExpanded: isExpanded,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(top: AppSpacing.s3Half),
            child: MyCourseUpNextCard(lessons: nowPlaying.lessons),
          ),
        ),
      ],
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
      spacing: AppSpacing.s3,
      children: [
        MyCourseAssessmentBadge(hasDot: isExpanded),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.s1,
                children: [
                  const AppIcon(
                    AppAssets.myCoursePlayingTimer,
                    size: MyCourseConstants.playingTimerWidth,
                    height: MyCourseConstants.playingTimerHeight,
                  ),
                  Text(
                    AppStrings.myCoursePlayingNow.tr,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        MyCourseLessonsToggle(isExpanded: isExpanded, onTap: onToggle),
      ],
    );
  }
}
