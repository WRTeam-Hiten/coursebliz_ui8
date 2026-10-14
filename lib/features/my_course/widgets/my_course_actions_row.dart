// ────────────────────────────────────────────────────────────────
// MyCourseActionsRow
// Under the player: the round like and share buttons on one side, the "Note"
// chip on the other. None has a screen or a service behind it yet, so each
// answers a tap with the press squeeze.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/round_button.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_svg_icon.dart';

class MyCourseActionsRow extends StatelessWidget {
  const MyCourseActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: ThemeConstants.spacing12,
          children: [
            _RoundAction(asset: AssetsConstants.myCourseLike),
            _RoundAction(asset: AssetsConstants.myCourseShare),
          ],
        ),
        _NoteChip(),
      ],
    );
  }
}

// The 1px outline is drawn inside the 8 padding, as Figma's stroke is, so
// the button is 18 + 2 x 8 = 34.
class _RoundAction extends StatelessWidget {
  const _RoundAction({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return RoundButton(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderColor: context.appColorExtension.outlineDim,
      padding: ThemeConstants.spacing8,
      onTap: pressOnly,
      child: HomeSvgIcon(asset, size: ThemeConstants.iconSize18),
    );
  }
}

class _NoteChip extends StatelessWidget {
  const _NoteChip();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SpringPress.builder(
      pressedScale: ThemeConstants.pressScaleWide,
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThemeConstants.radius8),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: pressOnly,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              start: ThemeConstants.spacing12,
              end: ThemeConstants.spacing14,
              top: ThemeConstants.spacing8,
              bottom: ThemeConstants.spacing8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: ThemeConstants.spacing8,
              children: [
                const HomeSvgIcon(
                  AssetsConstants.myCourseNote,
                  size: ThemeConstants.iconSize18,
                ),
                // Figma's on-primary-container is the brand's primary tone here
                // (the scheme's onPrimaryContainer is the much darker primary20).
                Text(
                  LabelKeys.myCourseNote.tr,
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
          color: SpringPress.pressedFill(
            colorScheme.primaryContainer,
            pressAmount,
          ),
          borderRadius: BorderRadius.circular(ThemeConstants.radius8),
        ),
        child: ink,
      ),
    );
  }
}
