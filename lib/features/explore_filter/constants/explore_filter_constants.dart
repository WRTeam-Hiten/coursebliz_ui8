// ────────────────────────────────────────────────────────────────
// Explore Filter constants
// Geometry that only the Explore filter sheet uses (the shared spacing scale
// is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class ExploreFilterConstants {
  ExploreFilterConstants._();

  // Figma's frame is 520 high; the heading and the bottom action keep their
  // own height and the area between them takes the rest.
  static const double sheetHeight = 520;

  // The tab rail on the left of the sheet.
  static const double tabRailWidth = 124;

  // The dot on a tab whose filter has a value picked.
  static const double tabIndicatorSize = 8;

  // ── Bottom action ──
  // Figma's "Shadow - L", mirrored above the bar (blur 42 is already
  // Flutter's blurRadius).
  static const double shadowAlpha = 0.04;
  static const double shadowOffsetY = 8;
  static const double shadowBlur = 42;

  // ── Categories ──
  // Figma's grid fixes its first row at 91; the rows under it size to their
  // content (89).
  static const double categoryFirstRowHeight = 91;
  // The gap between a category's name and its icon.
  static const double categoryCardGap = 11;
}
