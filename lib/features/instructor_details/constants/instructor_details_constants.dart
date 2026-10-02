// ────────────────────────────────────────────────────────────────
// Instructor Details constants
// Geometry that only the Instructor Details screen uses (the shared spacing
// scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class InstructorDetailsConstants {
  InstructorDetailsConstants._();

  // ── Cover ──
  // Figma's "Preview Media" is a 16:9 frame. The cards start this far above
  // its bottom edge (Figma's Main Container overlaps it by 42, and its 16
  // padding then leaves the first card 26 over the image).
  static const double coverAspectRatio = 1920 / 1080;
  static const double coverOverlap = 42;

  // Figma draws the image in a 390 x 292.5 box centered on the frame and
  // contained in it, so a taller image (the 3:2 preview) loses its top and
  // bottom to the frame and a 16:9 one fills it.
  static const double coverImageAspectRatio = 390 / 292.5;

  // ── Quick info ──
  // Figma draws the photo square, stretched to the 78 high text column beside
  // it (18 rating + 8 + 52 name and role). It is kept at that 78 rather than
  // stretched: measuring the column with a photo that has no intrinsic width
  // under-counts the role's lines on phones wider than Figma's 390.
  static const double photoSize = 78;

  // The tab drawn selected in Figma.
  static const int selectedTabIndex = 0;
}
