// ────────────────────────────────────────────────────────────────
// Course Details constants
// Geometry that only the Course Details and Course Info pages use (the
// shared tokens are in core/theme/).
// ────────────────────────────────────────────────────────────────

abstract final class CourseDetailsConstants {
  // ── Cover ──
  // The cover is a square the width of the content. The cards start this far
  // above its bottom edge (Figma's Main Container overlaps the Media by 42,
  // and its 16 padding then leaves the first card 26 over the image).
  static const double coverOverlap = 42;

  // ── Instructor ──
  static const double instructorImageSize = 52;
  // Figma's name box is 4 short of the info column, so the rating sits that
  // far in from the end.
  static const double instructorRatingEndInset = 4;

  // ── Outcomes ──
  // The tab the outcomes card opens on: Outcomes.
  static const int outcomesTabIndex = 0;
}
