// ────────────────────────────────────────────────────────────────
// SheetCloseButton
// Figma's "Close Button" in a bottom sheet's heading: an 18 cross on a round
// surface, 8 of padding. Closes the sheet, and squeezes while pressed.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/assets_constants.dart';
import '../../core/constants/theme_constants.dart';
import '../../features/home/widgets/home_svg_icon.dart';
import 'spring_press.dart';

class SheetCloseButton extends StatelessWidget {
  const SheetCloseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: MaterialLocalizations.of(context).closeButtonTooltip,
      child: SpringPress.builder(
        pressedScale: ThemeConstants.pressScaleRound,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: Get.back,
          child: const Padding(
            padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: HomeSvgIcon(
              AssetsConstants.assignmentsQuizzesClose,
              size: ThemeConstants.iconSize18,
            ),
          ),
        ),
        builder: (context, pressAmount, inkWell) => Material(
          color: SpringPress.pressedFill(
            Theme.of(context).colorScheme.surface,
            pressAmount,
          ),
          animationDuration: Duration.zero,
          shape: const CircleBorder(),
          child: inkWell,
        ),
      ),
    );
  }
}
