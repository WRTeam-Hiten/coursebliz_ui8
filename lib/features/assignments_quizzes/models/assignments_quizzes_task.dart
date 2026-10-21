import 'package:flutter/foundation.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_submission.dart';

enum AssignmentsQuizzesTaskKind { assignment, quiz }

// One assignment or quiz of a chapter: its title, points and due date, and
// for an assignment what its row opens under itself.
@immutable
class AssignmentsQuizzesTask {
  const AssignmentsQuizzesTask({
    required this.title,
    required this.kind,
    required this.points,
    required this.dueDate,
    this.submission,
    this.isOpen = false,
  });

  // Content from the backend, not a translation key.
  final String title;
  final AssignmentsQuizzesTaskKind kind;
  final int points;

  // The day the task is due; the row shows it as 24/10/2026 and the
  // submission sheet as 24th October 2026.
  final DateTime dueDate;

  // What the row opens under itself when it is tapped; a quiz has none.
  final AssignmentsQuizzesSubmission? submission;

  // Whether the row starts open (its chevron points up), as Figma draws the
  // first assignment of Prototyping Basics.
  final bool isOpen;

  AssignmentsQuizzesTask copyWith({
    String? title,
    AssignmentsQuizzesTaskKind? kind,
    int? points,
    DateTime? dueDate,
    AssignmentsQuizzesSubmission? submission,
    bool? isOpen,
  }) => AssignmentsQuizzesTask(
    title: title ?? this.title,
    kind: kind ?? this.kind,
    points: points ?? this.points,
    dueDate: dueDate ?? this.dueDate,
    submission: submission ?? this.submission,
    isOpen: isOpen ?? this.isOpen,
  );

  @override
  bool operator ==(Object other) =>
      other is AssignmentsQuizzesTask &&
      other.title == title &&
      other.kind == kind &&
      other.points == points &&
      other.dueDate == dueDate &&
      other.submission == submission &&
      other.isOpen == isOpen;

  @override
  int get hashCode =>
      Object.hash(title, kind, points, dueDate, submission, isOpen);
}
