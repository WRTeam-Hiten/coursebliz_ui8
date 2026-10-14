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

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/spring_fill.dart';
import '../../../commons/widgets/spring_press.dart';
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
    // The ripples need a Material of their own above the scrim.
    return Material(
      type: MaterialType.transparency,
      child: Padding(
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
                _VideoControl(AssetsConstants.myCourseFullscreen),
                _VideoControl(AssetsConstants.myCourseCaptions),
                _VideoControl(AssetsConstants.myCourseSettings),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// One of the player's corner icons (fullscreen, captions, settings). There is
// no video to control yet, so a tap only answers with a ripple.
class _VideoControl extends StatelessWidget {
  const _VideoControl(this.asset);

  final String asset;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: pressOnly,
      radius: ThemeConstants.iconSize24,
      child: HomeSvgIcon(asset, size: ThemeConstants.iconSize24),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton();

  @override
  Widget build(BuildContext context) {
    return SpringPress(
      pressedScale: ThemeConstants.pressScaleRound,
      child: MyCourseGlass(
        // The ripple needs a Material of its own above the glass fill.
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: pressOnly,
            child: const Padding(
              padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
              child: HomeSvgIcon(
                AssetsConstants.myCoursePlay,
                size: ThemeConstants.iconSize24,
              ),
            ),
          ),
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
