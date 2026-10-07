// ────────────────────────────────────────────────────────────────
// Purchase History constants
// Geometry that only the Purchase History screen uses (the shared spacing
// scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class PurchaseHistoryConstants {
  PurchaseHistoryConstants._();

  // ── Course title ──
  // Figma gives the title a 254 x 36 box: two lines, so a long name wraps
  // before the card's right edge ("... | Crash-" / "Course"). It keeps its 36
  // height for a one-line name and grows for a third line.
  static const double titleMaxWidth = 254;
  static const double titleMinHeight = 36;

  // ── Payment row ──
  // How the row's width is shared by the gateway name and the transaction id.
  static const int gatewayFlex = 2;
  static const int transactionIdFlex = 3;
}
