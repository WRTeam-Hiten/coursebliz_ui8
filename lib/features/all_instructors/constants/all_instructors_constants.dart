// ────────────────────────────────────────────────────────────────
// All instructors constants
// Geometry that only the instructor listing uses (the shared spacing scale is
// in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class AllInstructorsConstants {
  AllInstructorsConstants._();

  // ── Preview media ──
  // Figma's 334 x 187.875 frame is 16:9. The image inside it is laid out
  // 334 x 223 and centered, so its top and bottom are clipped; both are kept
  // as ratios of the width.
  static const double previewAspectRatio = 1920 / 1080;
  static const double previewImageAspectRatio = 334 / 223;
  static const double previewScrimAlpha = 0.32;

  // ── Profile photo ──
  // Figma draws it 107 x 107 and stretches it to the height of the name and
  // role beside it, so it stays square at whatever that height is.
  static const double profileAspectRatio = 1;
}
