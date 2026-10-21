// ────────────────────────────────────────────────────────────────
// Explore Filter constants
// Geometry that only the Explore filter sheet uses (the shared spacing scale
// is in core/theme/app_spacing.dart, the sheet height in app_layout.dart).
// ────────────────────────────────────────────────────────────────

abstract final class ExploreFilterConstants {
  // The tab rail on the start side of the sheet.
  static const double tabRailWidth = 124;

  // The dot on a tab whose filter has a value picked.
  static const double tabIndicatorSize = 8;

  // ── Categories ──
  // Figma's grid fixes its first row at 91; the rows under it size to their
  // content (89).
  static const double categoryFirstRowHeight = 91;
  // The gap between a category's name and its icon.
  static const double categoryCardGap = 11;
}
