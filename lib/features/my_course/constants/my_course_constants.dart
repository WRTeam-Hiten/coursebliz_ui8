// ────────────────────────────────────────────────────────────────
// My Course constants
// Geometry that only the My Course screen and its sheet use (the shared
// tokens are in core/theme/). Over the video, colors come from the theme's
// fixed roles (appColors.onFixed), which stay white in both themes.
// ────────────────────────────────────────────────────────────────

abstract final class MyCourseConstants {
  // ── Player ──
  // Figma's player is 390 x 219 and its video preview a 390 x 292.5 (4:3)
  // box clipped to that height, so both are kept as ratios of the width.
  static const double playerAspectRatio = 390 / 219;
  static const double previewAspectRatio = 4 / 3;

  // The scrim under the controls, and the frosted glass of the play button
  // and timeline.
  static const double scrimAlpha = 0.49;
  static const double glassAlpha = 0.32;
  // Figma's `backdrop-blur-[16px]` is a 16 standard deviation.
  static const double glassBlurSigma = 16;
  static const double timelineHeight = 8;

  // ── Lessons ──
  static const double assessmentIconSize = 34;
  // The red dot on the badge's top end corner (Figma's 8px "Ellipse 3"),
  // drawn in the theme's error color.
  static const double assessmentDotSize = 8;
  static const double playingTimerWidth = 16;
  static const double playingTimerHeight = 14;

  // ── Chapter Details sheet ──
  // Figma's frame is 544 high (heading 80, lectures 380, bottom action 84);
  // the sheet is at most that, so a short screen keeps its status bar clear.
  // Its lecture dividers stop 68 short of the 358 wide rows' end.
  static const double chapterSheetMaxHeight = 544;
  static const double lessonDividerEndInset = 68;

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
