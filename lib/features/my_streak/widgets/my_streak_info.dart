// ────────────────────────────────────────────────────────────────
// MyStreakInfo
// Figma's "Streak Info": the flame above "23 Day's Streak" and its line of
// encouragement. Shared by the summary card (a 100 yellow flame on white) and
// the streak celebration (a 220 flame in the page's light tone on the brand
// blue), which pass their own sizes and colors.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';

class MyStreakInfo extends StatelessWidget {
  const MyStreakInfo({
    super.key,
    required this.days,
    required this.flameSize,
    required this.titleColor,
    required this.messageColor,
    this.flameColor,
  });

  final int days;
  final double flameSize;
  final Color titleColor;
  final Color messageColor;

  // null keeps the flame's own yellow.
  final Color? flameColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.headlineMedium;

    return Column(
      spacing: ThemeConstants.spacing8,
      children: [
        HomeSvgIcon(
          AssetsConstants.profileStreak,
          size: flameSize,
          color: flameColor,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing6,
          children: [
            Text(
              LabelKeys.myStreakDaysTitle.trParams({'count': '$days'}),
              textAlign: TextAlign.center,
              style: titleStyle?.copyWith(
                color: titleColor,
                fontVariations: [
                  FontVariation.weight(
                    (titleStyle.fontWeight ?? FontWeight.w700).value.toDouble(),
                  ),
                  const FontVariation.opticalSize(
                    MyStreakConstants.titleOpticalSize,
                  ),
                ],
              ),
            ),
            Text(
              LabelKeys.myStreakMessage.tr,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: messageColor),
            ),
          ],
        ),
      ],
    );
  }
}
