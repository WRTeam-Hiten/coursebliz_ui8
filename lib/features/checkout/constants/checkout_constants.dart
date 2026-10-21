// ────────────────────────────────────────────────────────────────
// Checkout constants
// The Pay Now slider's geometry and timing, shared by the slider
// (CheckoutSlideToPay) and the two parts it draws (CheckoutSlideTrack,
// CheckoutSlideThumb). Values used by one widget live in that widget's file.
// ────────────────────────────────────────────────────────────────

class CheckoutConstants {
  CheckoutConstants._();

  // The round indicator the user drags along the track.
  static const double slideIndicatorSize = 40;

  // Share of the track the indicator must reach for a release to confirm.
  static const double slideCompleteThreshold = 0.85;

  // How long the indicator rests at the end, the track filled and "Paid" shown,
  // before sliding back.
  static const Duration slideResetDelay = Duration(milliseconds: 1500);
}
