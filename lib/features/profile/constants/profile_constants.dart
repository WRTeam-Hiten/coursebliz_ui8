// ────────────────────────────────────────────────────────────────
// Profile constants
// Geometry that only the Profile screen uses (the shared spacing scale is in
// core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class ProfileConstants {
  ProfileConstants._();

  // ── Header ──
  // Figma reserves 58 for the status bar (it grows on taller insets) and 64
  // for the app bar; the brand-colored band then runs 73 further down, behind
  // the top of the profile card.
  static const double statusBarMinHeight = 58;
  static const double appBarHeight = 64;
  static const double headerBandHeight = 73;
  static const double editButtonSize = 40;

  // Figma's "Shadow - L" under the edit button.
  static const double shadowAlpha = 0.04;
  static const double shadowOffsetY = 8;
  static const double shadowBlur = 42;

  // ── Profile card ──
  static const double photoSize = 64;

  // ── Quick actions ──
  // The icon sits in a 40 square: 24 icon + 8 padding a side.
  static const double statIconBoxSize = 40;

  // ── Menu ──
  static const double toggleWidth = 38;
  static const double toggleHeight = 20;
  // Gap between the thumb and the track's edge, and the thickness of the off
  // thumb's ring.
  static const double toggleThumbInset = 2;
  static const double toggleRingWidth = 3.2;
}
