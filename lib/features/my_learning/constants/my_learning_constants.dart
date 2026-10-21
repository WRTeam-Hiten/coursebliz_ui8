// ────────────────────────────────────────────────────────────────
// My Learning constants
// Geometry that only the My Learning tab uses. The shared tokens live in
// core/theme (AppSpacing, AppRadius, AppLayout).
// ────────────────────────────────────────────────────────────────

abstract final class MyLearningConstants {
  // ── Course list ──
  // The cards sit two to a row once the content column is this wide.
  static const double twoColumnMinWidth = 600;
  static const int twoColumns = 2;

  // ── Course card ──
  // Figma stretches the divider between a chapter's lectures and assessments
  // to its 15 high line of text (Home's is 16), which makes the chapter row
  // 39 and the card 155.
  static const double chapterStatDividerHeight = 15;

  // The side padding of a finished course's action button.
  static const double actionHorizontalPadding = 16;

  // ── Certificate dialog ──
  // Figma's card is 358 wide on a 390 screen (16 either side) and stops there
  // on tablets.
  static const double certificateMaxWidth = 390;

  // The preview's frame is 294:227. Figma sets the 640 x 495 image a little
  // larger than it (361 x 279 in a 358 x 276.4 frame, 2 in from the start) and
  // clips it, so those are kept as ratios of the frame.
  static const double certificateAspectRatio = 294 / 227;
  static const double certificateImageWidthFactor = 361 / 358;
  static const double certificateImageHeightFactor = 279 / (358 * 227 / 294);
  static const double certificateImageStartFactor = -2 / 358;

  // The dashed line on the seam under the preview; its dash is also its gap.
  static const double certificateDash = 8;

  // How far the preview's white reaches either side of that seam to cover it
  // (any value of at least a device pixel does).
  static const double certificateSeamOverlap = 1;

  // The logos are 95% of their 24 icon (Figma's 2.5% inset a side).
  static const double shareLogoSize = 22.8;
}
