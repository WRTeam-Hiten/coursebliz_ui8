// ────────────────────────────────────────────────────────────────
// Profile constants
// Geometry that only the Profile tab uses. The shared tokens live in
// core/theme (AppSpacing, AppRadius, AppLayout, AppShadows).
// ────────────────────────────────────────────────────────────────

abstract final class ProfileConstants {
  // ── Header ──
  // Below the app bar (AppLayout) the brand-colored band runs 73 further
  // down, behind the top of the profile card.
  static const double headerBandHeight = 73;

  // ── Profile card ──
  static const double photoSize = 64;

  // ── Quick actions ──
  // The icon sits in a 40 square: 24 icon + 8 padding a side.
  static const double statIconBoxSize = 40;

  // ── Menu ──
  static const double toggleWidth = 38;
  static const double toggleHeight = 22;
  // Gap between the thumb and the track's edge.
  static const double toggleThumbInset = 2;
  // The thumb stretches to this many times its width while the row is held,
  // the end it travels towards staying put.
  static const double toggleThumbStretch = 1.4;
}
