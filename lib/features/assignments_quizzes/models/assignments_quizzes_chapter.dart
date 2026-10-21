import 'package:flutter/foundation.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_task.dart';

// One chapter's card: its title, its number and its assignments and quizzes.
@immutable
class AssignmentsQuizzesChapter {
  const AssignmentsQuizzesChapter({
    required this.title,
    required this.number,
    required this.tasks,
    this.isCurrent = false,
  });

  // Content from the backend, not a translation key.
  final String title;

  // Shown as "Chapter 3" unless this is the chapter being studied now.
  final int number;
  final List<AssignmentsQuizzesTask> tasks;
  final bool isCurrent;

  AssignmentsQuizzesChapter copyWith({
    String? title,
    int? number,
    List<AssignmentsQuizzesTask>? tasks,
    bool? isCurrent,
  }) => AssignmentsQuizzesChapter(
    title: title ?? this.title,
    number: number ?? this.number,
    tasks: tasks ?? this.tasks,
    isCurrent: isCurrent ?? this.isCurrent,
  );

  @override
  bool operator ==(Object other) =>
      other is AssignmentsQuizzesChapter &&
      other.title == title &&
      other.number == number &&
      listEquals(other.tasks, tasks) &&
      other.isCurrent == isCurrent;

  @override
  int get hashCode =>
      Object.hash(title, number, Object.hashAll(tasks), isCurrent);
}
