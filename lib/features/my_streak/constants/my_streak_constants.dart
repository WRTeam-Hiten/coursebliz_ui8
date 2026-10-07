// ────────────────────────────────────────────────────────────────
// My Streak constants
// Geometry that only the My Streak screen uses (the shared spacing scale is in
// core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────
import 'dart:ui';

import '../../../core/constants/app_colors.dart';

class MyStreakConstants {
  MyStreakConstants._();

  // ── Summary card ──
  static const double flameSize = 100;

  // The 28 title ("23 Day's Streak") is 209px wide in Figma. The headline role
  // sets the optical size to the font size, which draws it 205px; 17 gives the
  // 209 (16 gives 211). The 16px headings match at their own size, so only
  // this larger one needs it.
  static const double titleOpticalSize = 17;

  // ── Streak celebration ──
  // The big flame, and how much of the page's light tone the line under the
  // title keeps (Figma draws it at 80% opacity).
  static const double celebrationFlameSize = 220;
  static const double celebrationMessageAlpha = 0.8;

  // ── Goals ──
  // A goal's row is its dot, a 70 wide day pill and a 12 high bar. Between two
  // goals a 32 high divider holds the connector (five 2 wide bars) beside a
  // hairline.
  static const double goalPillWidth = 70;
  static const double goalBarHeight = 12;
  static const double goalDividerHeight = 32;
  static const double goalConnectorWidth = 2;
  static const int goalConnectorSegments = 5;

  // ── Rewards ──
  static const double rewardThumbSize = 60;
  static const double illustrationWidth = 160;
  static const double illustrationHeight = 109.014;

  // The yellow baked into explore_no_results.svg, and what this frame draws
  // it in: the same illustration with the amber `AppColors.warning50`.
  static const Color _illustrationYellow = Color(0xFFFCCC42);
  static final Map<Color, Color> illustrationRecolor = {
    _illustrationYellow: AppColors.warning50,
  };

  // ── Reward sheet ──
  // It rises this many logical pixels while fading in (the same on any screen
  // height), and the scrim dims as much as Material's own sheet barrier.
  static const double rewardSheetRise = 32;
  static const double rewardSheetScrimAlpha = 0.54;

  // ── Reward indicators ──
  static const double indicatorHeight = 4;
  static const double indicatorWidth = 12;
  static const double indicatorActiveWidth = 32;
}
