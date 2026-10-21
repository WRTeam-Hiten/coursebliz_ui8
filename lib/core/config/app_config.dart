// ────────────────────────────────────────────────────────────────
// AppConfig
// App-wide settings a buyer changes in one place: the version shown in the
// app (keep it in step with `version:` in pubspec.yaml).
// ────────────────────────────────────────────────────────────────

abstract final class AppConfig {
  /// The version shown in the Home footer and on the Profile page.
  static const String displayedAppVersion = '1.0.0';
}
