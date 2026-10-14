// ────────────────────────────────────────────────────────────────
// System Language constants
// Geometry that only the System Language sheet uses (the shared spacing scale
// is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class SystemLanguageConstants {
  SystemLanguageConstants._();

  // Figma's sheet is 520 high and holds exactly five language rows; the app
  // offers fewer, so the sheet is cut down by the rows it lacks.
  static const int figmaRowCount = 5;

  // One language row: 16 padding around the 24 flag and radio.
  static const double rowHeight = 56;
}
