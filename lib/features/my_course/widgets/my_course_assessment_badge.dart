// ────────────────────────────────────────────────────────────────
// MyCourseAssessmentBadge
// The assessment badge beside the playing lesson, with its red dot on the top
// end corner. Tapping it opens Assignments & Quizzes. Figma's collapsed header
// hides the dot, so it fades out with the lesson list ([hasDot]). Drawn 34
// round, it answers taps across 44 (AppTapTarget).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_builder.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:get/get.dart';

class MyCourseAssessmentBadge extends StatelessWidget {
  const MyCourseAssessmentBadge({required this.hasDot, super.key});

  // Whether the red dot shows.
  final bool hasDot;

  static void _openAssignments() =>
      Get.toNamed<void>(AppRoutes.assignmentsQuizzes);

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.assignmentsQuizzesTitle.tr,
      child: AppTapTarget(
        child: AppSpringPress(
          pressedScale: AppMotion.pressScaleRound,
          child: SizedBox.square(
            dimension: MyCourseConstants.assessmentIconSize,
            child: Stack(
              children: [
                const AppIcon(
                  AppAssets.myCourseAssessment,
                  size: MyCourseConstants.assessmentIconSize,
                ),
                // Over the badge, not under it: its own fill would hide a
                // ripple drawn beneath.
                const Positioned.fill(
                  child: Material(
                    type: MaterialType.transparency,
                    shape: CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(onTap: _openAssignments),
                  ),
                ),
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  // The dot is part of the badge, so a tap on it opens the
                  // page.
                  child: IgnorePointer(
                    child: AppSpringBuilder(
                      target: hasDot ? 1 : 0,
                      spring: SpringConstants.effectsDefault,
                      builder: (context, opacity, dot) => Opacity(
                        opacity: opacity.clamp(0.0, 1.0),
                        child: dot,
                      ),
                      child: SizedBox.square(
                        dimension: MyCourseConstants.assessmentDotSize,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Theme.of(context).colorScheme.error,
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
      ),
    );
  }
}
