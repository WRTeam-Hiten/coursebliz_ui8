// ────────────────────────────────────────────────────────────────
// Ratings & Reviews constants
// Geometry that only the Ratings & Reviews screen uses (the shared spacing
// scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class RatingsReviewsConstants {
  RatingsReviewsConstants._();

  // ── Top section ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  // 12 padding around the 40 back button.
  static const double appBarHeight = 64;

  // ── Rate card ──
  static const double instructorImageSize = 50;
  static const int instructorRoleMaxLines = 2;

  // Figma draws five stars with the first three picked; that is where the
  // picker starts.
  static const int starCount = 5;
  static const int initialStarCount = 3;
  static const double starIconSize = 24;
  static const double commentFieldHeight = 100;
}
