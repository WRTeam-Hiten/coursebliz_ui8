// ────────────────────────────────────────────────────────────────
// Explore constants
// Geometry that only the Explore screen uses (the shared spacing scale is in
// core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class ExploreConstants {
  ExploreConstants._();

  // ── Top section ──
  // Figma's app bar (title only, no back button) is 64 tall; the status bar
  // space above it is the category listing's 58.
  static const double appBarHeight = 64;

  // ── No results ──
  // Figma's illustration frame.
  static const double noResultsImageWidth = 293.539;
  static const double noResultsImageHeight = 200;

  // Figma sets its 24px title as if the font's optical size stopped at 16:
  // measured on the title, 294px wide as drawn, against 287px at the 24 the
  // headline role asks for and 295px at 16. The 16px headings match at their
  // own size, so only this larger one needs it.
  static const double noResultsTitleOpticalSize = 16;
}
