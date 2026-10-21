// ────────────────────────────────────────────────────────────────
// MyCourseActionsRow
// Under the player: the round like and share buttons on one side, the "Note"
// chip on the other. Each answers a tap with the demo notice. The row answers
// taps 44 high, so the 34 buttons' grown tap targets reach past its edges.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_round_button.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class MyCourseActionsRow extends StatelessWidget {
  const MyCourseActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppTapTarget(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: AppSpacing.s3,
            children: [
              _RoundAction(
                asset: AppAssets.myCourseLike,
                label: AppStrings.commonLike,
              ),
              _RoundAction(
                asset: AppAssets.myCourseShare,
                label: AppStrings.commonShare,
              ),
            ],
          ),
          _NoteChip(),
        ],
      ),
    );
  }
}

// The 1px outline is drawn inside the 8 padding, as Figma's stroke is, so
// the button is 18 + 2 x 8 = 34 (AppRoundButton answers taps across 44).
class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.asset, required this.label});

  final String asset;

  // Translation key of what the button does.
  final String label;

  @override
  Widget build(BuildContext context) {
    return AppRoundButton(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderColor: context.appColors.outlineDim,
      padding: AppSpacing.s2,
      onTap: showDemoNotice,
      semanticLabel: label.tr,
      child: AppIcon(asset, size: AppIconSize.s18),
    );
  }
}

class _NoteChip extends StatelessWidget {
  const _NoteChip();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppSpringPress.builder(
      pressedScale: AppMotion.pressScaleWide,
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: showDemoNotice,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: AppSpacing.s3,
              end: AppSpacing.s3Half,
              top: AppSpacing.s2,
              bottom: AppSpacing.s2,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s2,
              children: [
                const AppIcon(
                  AppAssets.myCourseNote,
                  size: AppIconSize.s18,
                ),
                // Figma's on-primary-container is the brand's primary tone here
                // (the scheme's onPrimaryContainer is the much darker primary20).
                Text(
                  AppStrings.myCourseNote.tr,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colorScheme.primary),
                ),
              ],
            ),
          ),
        ),
      ),
      builder: (context, pressAmount, ink) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppSpringPress.pressedFill(
            colorScheme.primaryContainer,
            pressAmount,
          ),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: ink,
      ),
    );
  }
}
