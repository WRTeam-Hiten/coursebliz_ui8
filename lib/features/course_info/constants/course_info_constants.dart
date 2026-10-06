// ────────────────────────────────────────────────────────────────
// Course Info constants
// Geometry that only the Course Info screen uses (the shared spacing scale is
// in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class CourseInfoConstants {
  CourseInfoConstants._();

  // ── Top section ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  // 12 padding around the 40 back button.
  static const double appBarHeight = 64;

  // ── Cover ──
  // A square the width of the content, like Course Details' cover, so the
  // course's square illustration shows whole instead of being cropped.
  static const double coverAspectRatio = 1;
}
