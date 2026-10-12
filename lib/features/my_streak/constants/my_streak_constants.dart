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

  // How the celebration plays (springs: see SpringConstants). Times are in
  // milliseconds from the moment the page has arrived; the pieces come in this
  // order: the flame, its title, the count ticking over from the day before,
  // the week card, its seven days one by one, and the button last.
  static const int celebrationFlameAt = 100;
  static const double celebrationFlameKick = 4;
  // The flame starts turned this many degrees and swings upright.
  static const double celebrationFlameTurn = 28;
  // The flame is fully visible once it is this fraction of the way popped in.
  static const double celebrationFlameFadeSpeed = 2.5;
  static const int celebrationTitleAt = 380;
  static const double celebrationTitleRise = 14;
  static const int celebrationCountAt = 520;
  static const double celebrationCountKick = 5;
  static const int celebrationWeekAt = 620;
  static const double celebrationWeekRise = 40;
  static const int celebrationDaysAt = 760;
  static const int celebrationDayStagger = 85;
  static const double celebrationDayStartScale = 0.3;
  static const double celebrationDayKick = 4;
  // The day just kept, last of the checked ones, pops harder.
  static const double celebrationTodayKick = 7;
  // Tapping a day on the celebration's week pops it past full size when it is
  // checked and dips it when it is unchecked.
  static const double dayTapKick = 6;
  static const double dayTapDipKick = -4;
  static const int celebrationButtonAt = 1350;
  static const double celebrationButtonRise = 40;
  // Everything has settled by then.
  static const Duration celebrationDuration = Duration(milliseconds: 2500);
  // The page is taken as arrived once its slide in has got this far.
  static const double celebrationStartAfterRoute = 0.4;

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
