// ────────────────────────────────────────────────────────────────
// MyCoursePlayerView
// Figma's "Player View": the video preview under a dark scrim, with the
// back arrow and three tool icons on top, a frosted play button in the
// middle and the timeline (elapsed time > track > total time) at the bottom.
//
// Everything over the video is white whatever the theme, so none of it reads
// from the ColorScheme except the scrim. With the controls hidden (the
// Discussion tab) the video shows plain, with no scrim either.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_fill.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_player.dart';
import 'my_course_glass.dart';

class MyCoursePlayerView extends StatelessWidget {
  const MyCoursePlayerView({
    super.key,
    required this.player,
    this.showControls = true,
  });

  final MyCoursePlayer player;
  final bool showControls;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: MyCourseConstants.playerAspectRatio,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Taller than the player and pinned to its top, so the bottom of
          // the preview is clipped, as in Figma.
          PositionedDirectional(
            top: 0,
            start: 0,
            end: 0,
            child: AspectRatio(
              aspectRatio: MyCourseConstants.previewAspectRatio,
              child: Image.asset(player.previewAsset, fit: BoxFit.cover),
            ),
          ),
          // Hidden controls fade out and stop taking taps or semantics.
          IgnorePointer(
            ignoring: !showControls,
            child: ExcludeSemantics(
              excluding: !showControls,
              child: AnimatedOpacity(
                opacity: showControls ? 1 : 0,
                duration: ThemeConstants.selectionDuration,
                child: ColoredBox(
                  color: Theme.of(context).colorScheme.scrim.withValues(
                    alpha: MyCourseConstants.scrimAlpha,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const _TopControls(),
                      const _PlayButton(),
                      _Timeline(player: player),
                    ],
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

class _TopControls extends StatelessWidget {
  const _TopControls();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Tooltip(
            message: MaterialLocalizations.of(context).backButtonTooltip,
            child: InkResponse(
              onTap: Get.back,
              radius: ThemeConstants.iconSize24,
              child: const CategoryCoursesBackArrow(
                color: MyCourseConstants.onVideo,
              ),
            ),
          ),
          const Row(
            spacing: ThemeConstants.spacing16,
            children: [
              HomeSvgIcon(
                AssetsConstants.myCourseFullscreen,
                size: ThemeConstants.iconSize24,
              ),
              HomeSvgIcon(
                AssetsConstants.myCourseCaptions,
                size: ThemeConstants.iconSize24,
              ),
              HomeSvgIcon(
                AssetsConstants.myCourseSettings,
                size: ThemeConstants.iconSize24,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton();

  @override
  Widget build(BuildContext context) {
    return const MyCourseGlass(
      child: Padding(
        padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
        child: HomeSvgIcon(
          AssetsConstants.myCoursePlay,
          size: ThemeConstants.iconSize24,
        ),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.player});

  final MyCoursePlayer player;

  @override
  Widget build(BuildContext context) {
    final timeStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(color: MyCourseConstants.onVideo);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: ThemeConstants.spacing16,
        vertical: ThemeConstants.spacing12,
      ),
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          Text(player.position, style: timeStyle),
          Expanded(
            child: SizedBox(
              height: MyCourseConstants.timelineHeight,
              child: MyCourseGlass(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  // Fills from empty to the played share when the player
                  // appears.
                  child: SpringFill(
                    builder: (context, fill) => FractionallySizedBox(
                      widthFactor: (player.progress * fill).clamp(0.0, 1.0),
                      heightFactor: 1,
                      child: const ColoredBox(color: MyCourseConstants.onVideo),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Text(player.duration, style: timeStyle),
        ],
      ),
    );
  }
}
