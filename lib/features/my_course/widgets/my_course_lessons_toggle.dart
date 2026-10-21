// ────────────────────────────────────────────────────────────────
// MyCourseLessonsToggle
// The round button beside the playing lesson that opens and closes the lesson
// list: the chevron points up while the list is open and down while it is
// closed. It turns half a turn as the list opens or shuts, on a quick spring
// that swings it a few degrees past before it settles; a turn, not a flip
// over its axis, so the arrow never goes edge-on and vanishes half way.
// Drawn 34 round, it answers taps across 44 (AppTapTarget).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_builder.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class MyCourseLessonsToggle extends StatelessWidget {
  const MyCourseLessonsToggle({
    required this.isExpanded,
    required this.onTap,
    super.key,
  });

  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return Tooltip(
      message: isExpanded
          ? localizations.expandedIconTapHint
          : localizations.collapsedIconTapHint,
      child: AppTapTarget(
        child: AppSpringPress.builder(
          pressedScale: AppMotion.pressScaleRound,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
              child: AppSpringBuilder(
                target: isExpanded ? 0.5 : 0,
                spring: SpringConstants.spatialFast,
                builder: (context, turns, icon) =>
                    Transform.rotate(angle: turns * 2 * math.pi, child: icon),
                child: const AppIcon(
                  AppAssets.myCourseChevronDown,
                  size: AppIconSize.s18,
                ),
              ),
            ),
          ),
          builder: (context, pressAmount, inkWell) => Material(
            color: AppSpringPress.pressedFill(
              Theme.of(context).colorScheme.surfaceContainerLow,
              pressAmount,
            ),
            animationDuration: Duration.zero,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: inkWell,
          ),
        ),
      ),
    );
  }
}
