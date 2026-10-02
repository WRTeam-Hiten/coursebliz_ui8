// ────────────────────────────────────────────────────────────────
// My Course constants
// Geometry and colors that only the My Course screen uses (the shared
// spacing scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/painting.dart';

import '../../../core/constants/app_colors.dart';

class MyCourseConstants {
  MyCourseConstants._();

  // ── Status bar ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  // ── Player ──
  // Figma's player is 390 x 219 and its video preview a 390 x 292.5 (4:3)
  // box clipped to that height, so both are kept as ratios of the width.
  static const double playerAspectRatio = 390 / 219;
  static const double previewAspectRatio = 4 / 3;

  // The controls sit over the video, so their colors do not follow the
  // theme: white glyphs on a dark scrim and frosted-white glass.
  static const Color onVideo = AppColors.neutral100;
  static const double scrimAlpha = 0.49;
  static const double glassAlpha = 0.32;
  // Figma's `backdrop-blur-[16px]` is a 16 standard deviation.
  static const double glassBlurSigma = 16;
  static const double timelineHeight = 8;

  // ── Lessons ──
  static const double assessmentIconSize = 34;
  static const double playingTimerWidth = 16;
  static const double playingTimerHeight = 14;

  // The check marks are exported with their stroke overhang, so each is
  // placed by its own offset inside the box Figma draws it in (the inset
  // 16.67% / 26.43% less the stroke's half-width overhang).
  static const double upNextCheckBoxWidth = 16;
  static const double upNextCheckBoxHeight = 14;
  static const double upNextCheckWidth = 11.7048;
  static const double upNextCheckHeight = 7.52043;
  static const double upNextCheckLeft = 2;
  static const double upNextCheckTop = 3.0332;

  static const double chapterCheckWidth = 13.1679;
  static const double chapterCheckHeight = 9.45483;
  static const double chapterCheckLeft = 2.25;
  static const double chapterCheckTop = 4.0074;

  // ── Chapters ──
  static const double chapterStatusIconSize = 24;
  static const double chapterActionPadding = 8;
  static const double connectorHeight = 32;
  static const int connectorBarCount = 5;
  static const double connectorBarWidth = 2;
  static const double connectorBarHeight = 4.8;

  // ── Tabs ──
  // The tab that is drawn selected in Figma.
  static const int selectedTabIndex = 0;
}
