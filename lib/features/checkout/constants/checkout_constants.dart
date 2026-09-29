// ────────────────────────────────────────────────────────────────
// Checkout constants
// Geometry that only the Checkout screen uses (the shared spacing scale is
// in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class CheckoutConstants {
  CheckoutConstants._();

  // ── Top section ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  // 12 padding around the 40 back button.
  static const double appBarHeight = 64;

  // ── Course card ──
  // Figma's square thumbnail stretches to the card's 90px content height.
  static const double courseThumbSize = 90;

  // ── Detail cards ──
  static const double cardHeadingHeight = 20;
  static const double editIconWidth = 16;
  static const double editIconHeight = 14;
  static const double receiptIconWidth = 20.571;
  static const double receiptIconHeight = 18;

  // ── Payment options ──
  static const double paymentIconSize = 38;

  // ── Shadows ──
  // Figma's "Shadow - L" (blur 42 is already Flutter's blurRadius), under
  // the detail cards and, mirrored, above the bottom bar.
  static const double shadowAlpha = 0.04;
  static const double shadowOffsetY = 8;
  static const double shadowBlur = 42;

  // ── Pay bar ──
  static const double slideIndicatorSize = 40;

  // Share of the track the indicator must reach for a release to confirm.
  static const double slideCompleteThreshold = 0.85;
  static const Duration slideSettleDuration = Duration(milliseconds: 250);

  // How long the indicator rests at the end before sliding back.
  static const Duration slideResetDelay = Duration(milliseconds: 800);
}
