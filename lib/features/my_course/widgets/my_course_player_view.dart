// ────────────────────────────────────────────────────────────────
// MyCoursePlayerView
// Figma's "Player View".
// Layout: the video preview under a dark scrim, with the back arrow and three
// tool icons (fullscreen, captions, settings) on top, a frosted play button
// in the middle and the timeline (elapsed time > track > total time) at the
// bottom.
// Everything over the video is white whatever the theme (the theme's fixed
// on-color), and only the scrim reads from the ColorScheme. With the controls
// hidden (the Discussion and Course Info tabs) the video shows plain, with no
// scrim either. Each icon answers taps across 44 and has a translated
// tooltip.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_spring_fill.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_player.dart';
import 'package:foxora/features/my_course/utils/my_course_formatters.dart';
import 'package:foxora/features/my_course/widgets/my_course_glass.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyCoursePlayerView extends StatelessWidget {
  const MyCoursePlayerView({
    required this.player,
    super.key,
    this.hasControls = true,
  });

  final MyCoursePlayer player;

  // Whether the scrim and the controls show over the video.
  final bool hasControls;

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
              child: AppImage(player.previewAsset, fit: BoxFit.cover),
            ),
          ),
          // Hidden controls fade out and stop taking taps or semantics.
          IgnorePointer(
            ignoring: !hasControls,
            child: ExcludeSemantics(
              excluding: !hasControls,
              child: AnimatedOpacity(
                opacity: hasControls ? 1 : 0,
                duration: AppDurations.selection,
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
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        // The row answers taps 44 high, so the 24 icons' grown tap targets
        // reach past its edges.
        child: AppTapTarget(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _VideoControl(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onTap: Get.back<void>,
                child: AppBackArrow(color: context.appColors.onFixed),
              ),
              Row(
                spacing: AppSpacing.s4,
                children: [
                  _VideoControl(
                    tooltip: AppStrings.myCourseFullscreen.tr,
                    child: const AppIcon(
                      AppAssets.myCourseFullscreen,
                      size: AppIconSize.s24,
                    ),
                  ),
                  _VideoControl(
                    tooltip: AppStrings.myCourseCaptions.tr,
                    child: const AppIcon(
                      AppAssets.myCourseCaptions,
                      size: AppIconSize.s24,
                    ),
                  ),
                  _VideoControl(
                    tooltip: AppStrings.myCourseVideoSettings.tr,
                    child: const AppIcon(
                      AppAssets.myCourseSettings,
                      size: AppIconSize.s24,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// One of the player's corner icons, with a round ripple. Without [onTap] it
// answers with the demo notice (the template plays no video).
class _VideoControl extends StatelessWidget {
  const _VideoControl({
    required this.tooltip,
    required this.child,
    this.onTap = showDemoNotice,
  });

  final String tooltip;
  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: AppTapTarget(
        child: InkResponse(
          onTap: onTap,
          radius: AppIconSize.s24,
          child: child,
        ),
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton();

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.myCoursePlayVideo.tr,
      child: const AppTapTarget(
        child: AppSpringPress(
          pressedScale: AppMotion.pressScaleRound,
          child: MyCourseGlass(
            // The ripple needs a Material of its own above the glass fill.
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: showDemoNotice,
                child: Padding(
                  padding: EdgeInsetsDirectional.all(AppSpacing.s2),
                  child: AppIcon(
                    AppAssets.myCoursePlay,
                    size: AppIconSize.s24,
                  ),
                ),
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
    final onVideo = context.appColors.onFixed;
    final timeStyle = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(color: onVideo);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s3,
      ),
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Text(MyCourseFormatters.clock(player.position), style: timeStyle),
          Expanded(
            child: SizedBox(
              height: MyCourseConstants.timelineHeight,
              child: MyCourseGlass(
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  // Fills from empty to the played share when the player
                  // appears.
                  child: AppSpringFill(
                    builder: (context, fill) => FractionallySizedBox(
                      widthFactor: (player.progress * fill).clamp(0.0, 1.0),
                      heightFactor: 1,
                      child: ColoredBox(color: onVideo),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Text(MyCourseFormatters.clock(player.duration), style: timeStyle),
        ],
      ),
    );
  }
}
