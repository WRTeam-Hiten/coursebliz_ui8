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
  // The red dot on the badge's top end corner (Figma's 8px "Ellipse 3"). Its
  // red is Figma's own, not the theme's error color.
  static const double assessmentDotSize = 8;
  static const Color assessmentDot = Color(0xFFFF0000);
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

  // ── Chapter Details sheet ──
  // Figma's frame is 544 high (heading 80, lectures 380, bottom action 84).
  // Its lecture dividers are 290 wide under 358 wide rows.
  static const double chapterSheetHeight = 544;
  static const double lessonDividerWidth = 290;

  // ── Course Info ──
  // The course card's thumbnail is 90 square and its text column is 90 tall
  // (it grows past that only when the title needs more lines).
  static const double infoCardContentHeight = 90;

  // ── Discussion ──
  // Figma sets the message text in a 218 wide box inside 16 of padding a side
  // (250). Its longest line measures 217.9 there but 218.2 here, so half a
  // pixel of slack keeps Figma's line breaks. The own message's bottom end
  // corner is rounder than the 12 the others use.
  static const double messageBubbleMaxWidth = 250.5;
  static const double ownMessageCornerRadius = 32;
  static const double messageLineThickness = 1;
  static const double messageInputHeight = 48;
}
