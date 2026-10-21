// ────────────────────────────────────────────────────────────────
// Ratings & Reviews constants
// Geometry that only the Ratings & Reviews screen uses (the shared spacing
// scale is in core/theme/app_spacing.dart).
// ────────────────────────────────────────────────────────────────

abstract final class RatingsReviewsConstants {
  // ── Rate card ──
  static const double instructorImageSize = 50;
  static const int instructorRoleMaxLines = 2;

  // Figma draws five stars with the first three picked; that is where the
  // picker starts.
  static const int starCount = 5;
  static const int initialStarCount = 3;
  static const double starIconSize = 24;

  // Figma's comment box is 100 high; it grows with very large text.
  static const double commentFieldMinHeight = 100;
}
