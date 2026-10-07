// ────────────────────────────────────────────────────────────────
// Notifications constants
// Geometry that only the Notifications screen uses (the shared spacing scale
// is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class NotificationsConstants {
  NotificationsConstants._();

  // ── Icon tile ──
  // A 42 square tile with Figma's odd 8.842 corner radius; the illustration
  // is a 44 frame centered on it, so it overhangs the tile by 1 on each side
  // (Figma does not clip it).
  static const double iconTileSize = 42;
  static const double iconTileRadius = 8.842;
  static const double iconFrameSize = 44;

  // The gift is drawn 72.73% of that frame (32), centered.
  static const double giftIconSize = 32;
}
