// ────────────────────────────────────────────────────────────────
// MyStreakInfo
// Figma's "Streak Info": the flame above "23 Day's Streak" and its line of
// encouragement. Shared by the summary card (a 100 yellow flame on white) and
// the streak celebration (a 220 flame in the page's light tone on the brand
// blue), which pass their own sizes and colors.
//
// Given a `motion` (the celebration's), the flame pops in turning upright, the
// title fades in rising, and the count rolls over from the day before.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/widgets/streak_celebration_motion.dart';
import 'package:get/get.dart';

class MyStreakInfo extends StatelessWidget {
  const MyStreakInfo({
    required this.days,
    required this.flameSize,
    required this.titleColor,
    required this.messageColor,
    super.key,
    this.flameColor,
    this.motion,
  });

  final int days;
  final double flameSize;
  final Color titleColor;
  final Color messageColor;

  // null keeps the flame's own yellow.
  final Color? flameColor;

  // null draws the streak as it stands.
  final StreakCelebrationMotion? motion;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final titleStyle = textTheme.headlineMedium?.copyWith(
      color: titleColor,
      fontVariations: [
        FontVariation.weight(
          (textTheme.headlineMedium?.fontWeight ?? FontWeight.w700).value
              .toDouble(),
        ),
        const FontVariation.opticalSize(MyStreakConstants.titleOpticalSize),
      ],
    );
    final motion = this.motion;

    Widget flame = AppIcon(
      AppAssets.profileStreak,
      size: flameSize,
      color: flameColor,
    );
    Widget title = Text(
      AppStrings.myStreakDaysTitle.trParams({'count': '$days'}),
      textAlign: TextAlign.center,
      style: titleStyle,
    );
    Widget message = Text(
      AppStrings.myStreakMessage.tr,
      textAlign: TextAlign.center,
      style: textTheme.bodyMedium?.copyWith(color: messageColor),
    );

    if (motion != null) {
      flame = Opacity(
        opacity: (motion.flame * MyStreakConstants.celebrationFlameFadeSpeed)
            .clamp(0.0, 1.0),
        child: Transform.rotate(
          angle:
              (1 - motion.flame) *
              -MyStreakConstants.celebrationFlameTurn *
              math.pi /
              180,
          child: Transform.scale(scale: motion.flame, child: flame),
        ),
      );
      title = Transform.translate(
        offset: Offset(0, motion.titleRise),
        child: _RollingTitle(days: days, motion: motion, style: titleStyle),
      );
      message = Opacity(
        opacity: motion.titleFade.clamp(0.0, 1.0),
        child: message,
      );
      title = Opacity(opacity: motion.titleFade.clamp(0.0, 1.0), child: title);
    }

    return Column(
      spacing: AppSpacing.s2,
      children: [
        flame,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s1Half,
          children: [title, message],
        ),
      ],
    );
  }
}

// The title with its count rolling over: the day before slides up and out
// while today slides up in from below, inside the line, then the count bumps
// bigger as it lands. The title is a translation with the count as a
// placeholder, so the words around the count come from it, in either language.
class _RollingTitle extends StatelessWidget {
  const _RollingTitle({
    required this.days,
    required this.motion,
    required this.style,
  });

  final int days;
  final StreakCelebrationMotion motion;
  final TextStyle? style;

  static const String _placeholder = '@count';

  @override
  Widget build(BuildContext context) {
    final parts = AppStrings.myStreakDaysTitle.tr.split(_placeholder);
    final before = parts.first;
    final after = parts.skip(1).join(_placeholder);
    final roll = motion.count.clamp(0.0, 1.0);

    // The count is sized by today's number; the day before is laid over it.
    final count = ClipRect(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Opacity(opacity: 0, child: Text('$days', style: style)),
          FractionalTranslation(
            translation: Offset(0, -roll),
            child: Opacity(
              opacity: 1 - roll,
              child: Text('${days - 1}', style: style),
            ),
          ),
          FractionalTranslation(
            translation: Offset(0, 1 - roll),
            child: Opacity(
              opacity: roll,
              child: Text('$days', style: style),
            ),
          ),
        ],
      ),
    );

    // The rolling count is built from separate pieces that cannot wrap, so the
    // headline number art scales down on a narrow screen instead.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (before.isNotEmpty) Text(before, style: style),
          Transform.scale(scale: motion.bump, child: count),
          if (after.isNotEmpty) Text(after, style: style),
        ],
      ),
    );
  }
}
