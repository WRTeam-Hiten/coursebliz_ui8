// ────────────────────────────────────────────────────────────────
// RouteDurations
// Transition times of the routes that do not use SpringPageTransition's
// spring-settled duration.
// ────────────────────────────────────────────────────────────────

abstract final class RouteDurations {
  /// How long onboarding takes to fade in over the finished splash.
  static const Duration splashHandoff = Duration(milliseconds: 300);
}
