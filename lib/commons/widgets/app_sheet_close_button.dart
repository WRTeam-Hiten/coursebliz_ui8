// ────────────────────────────────────────────────────────────────
// AppSheetCloseButton
// Figma's "Close Button" in a bottom sheet's heading: an 18 cross on a round
// surface, 8 of padding. Closes the sheet, and squeezes while pressed.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// The round close button of a bottom sheet's heading.
class AppSheetCloseButton extends StatelessWidget {
  /// Closes the sheet when tapped.
  const AppSheetCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: MaterialLocalizations.of(context).closeButtonTooltip,
      // 34 drawn; taps count across 44.
      child: AppTapTarget(
        child: AppSpringPress.builder(
          pressedScale: AppMotion.pressScaleRound,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: Get.back<void>,
            child: const Padding(
              padding: EdgeInsetsDirectional.all(AppSpacing.s2),
              child: AppIcon(
                AppAssets.assignmentsQuizzesClose,
                size: AppIconSize.s18,
              ),
            ),
          ),
          builder: (context, pressAmount, inkWell) => Material(
            color: AppSpringPress.pressedFill(
              Theme.of(context).colorScheme.surface,
              pressAmount,
            ),
            animationDuration: Duration.zero,
            shape: const CircleBorder(),
            child: inkWell,
          ),
        ),
      ),
    );
  }
}
