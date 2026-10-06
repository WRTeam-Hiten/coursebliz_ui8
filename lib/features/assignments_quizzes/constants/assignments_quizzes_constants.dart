// ────────────────────────────────────────────────────────────────
// Assignments & Quizzes constants
// Geometry that only the Assignments & Quizzes screen uses (the shared
// spacing scale is in core/constants/theme_constants.dart).
// ────────────────────────────────────────────────────────────────

class AssignmentsQuizzesConstants {
  AssignmentsQuizzesConstants._();

  // ── Top section ──
  // Figma reserves 58 for the status bar; it grows on taller insets.
  static const double statusBarMinHeight = 58;

  // 12 padding around the 40 back button.
  static const double appBarHeight = 64;

  // ── Chapter card ──
  // The note icon beside "Current Chapter" is 16 x 14.
  static const double chapterIconWidth = 16;
  static const double chapterIconHeight = 14;

  // ── Tasks ──
  // The expanded task's chevron turns half a turn (two quarters), so the one
  // exported arrow-down serves both states.
  static const int chevronExpandedQuarterTurns = 2;

  // ── "My Submission" sheet ──
  // Figma's frame is 520 high; the heading and the bottom action keep their
  // own height and the area between them takes the rest.
  static const double sheetHeight = 520;

  // The cross in the close button is 18, with 8 of padding around it.
  static const double closeIconSize = 18;

  static const double titleFieldHeight = 48;
  static const double uploadBoxHeight = 100;

  // The upload box's outline is dashed 8 on, 8 off.
  static const double uploadBoxDash = 8;
}
