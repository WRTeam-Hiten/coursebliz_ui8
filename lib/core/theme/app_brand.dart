// ────────────────────────────────────────────────────────────────
// AppBrand
// The brand palettes exported from Figma, one per variable mode (Default,
// Boby, Muny). A brand changes only the Primary and Secondary tonal scales;
// Neutral, Success, Warning and Error are shared. The app ships on Boby;
// pass another brand to AppTheme.light / AppTheme.dark to re-brand.
// ────────────────────────────────────────────────────────────────

/// A Figma brand mode.
enum AppBrand {
  /// Figma's "Default" mode (violet).
  defaultBrand,

  /// Figma's "Boby" mode (blue): the brand every screen is designed in.
  boby,

  /// Figma's "Muny" mode (sky blue).
  muny;

  /// The brand the app ships with.
  static const AppBrand shipped = boby;
}
