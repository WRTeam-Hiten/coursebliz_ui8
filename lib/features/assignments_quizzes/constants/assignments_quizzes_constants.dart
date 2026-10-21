// ────────────────────────────────────────────────────────────────
// Assignments & Quizzes constants
// Geometry that only the Assignments & Quizzes screen uses (the shared
// spacing scale is in core/theme/app_spacing.dart).
// ────────────────────────────────────────────────────────────────

abstract final class AssignmentsQuizzesConstants {
  // ── Chapter card ──
  // The note icon beside "Current Chapter" is 16 x 14.
  static const double chapterIconWidth = 16;
  static const double chapterIconHeight = 14;

  // ── Tasks ──
  // The expanded task's chevron turns half a turn (two quarters), so the one
  // exported arrow-down serves both states.
  static const int chevronExpandedQuarterTurns = 2;

  // ── "My Submission" sheet ──
  // The upload box is at least 100 high (it grows with large text) and its
  // outline is dashed 8 on, 8 off.
  static const double uploadBoxMinHeight = 100;
  static const double uploadBoxDash = 8;
}
