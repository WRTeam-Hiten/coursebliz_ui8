// ────────────────────────────────────────────────────────────────
// AppDelays
// The simulated latency every demo repository awaits, so loading states show
// the way they would against a real backend.
// ────────────────────────────────────────────────────────────────

abstract final class AppDelays {
  /// How long a demo repository call takes to answer.
  static const Duration network = Duration(milliseconds: 400);
}
