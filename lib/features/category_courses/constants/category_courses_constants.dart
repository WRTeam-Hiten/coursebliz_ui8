// ────────────────────────────────────────────────────────────────
// Category courses constants
// Geometry that only the category course listing uses (the shared spacing
// scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class CategoryCoursesConstants {
  CategoryCoursesConstants._();

  // ── Top section ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;
  static const double appBarHeight = 72;

  // Figma's "Shadow - L" under the round back / filter buttons. Figma's blur
  // of 42 is a 21 standard deviation, which is what Flutter's blurRadius
  // takes twice over.
  static const double iconButtonShadowAlpha = 0.04;
  static const double iconButtonShadowOffsetY = 8;
  static const double iconButtonShadowBlur = 42;

  // ── Back arrow ──
  // Where each exported piece sits inside the 24 box: Figma's inset
  // (24 * 14.58% / 24.71% for the chevron, 24 * 15.29% / 50% for the shaft)
  // minus the 0.75 half-stroke that each SVG extends past its path.
  static const double backChevronLeft = 2.7492;
  static const double backChevronTop = 5.1804;
  static const double backShaftLeft = 2.9196;
  static const double backShaftTop = 11.25;
}
