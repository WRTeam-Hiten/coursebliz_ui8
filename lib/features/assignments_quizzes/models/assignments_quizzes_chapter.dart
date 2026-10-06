import 'assignments_quizzes_task.dart';

class AssignmentsQuizzesChapter {
  const AssignmentsQuizzesChapter({
    required this.title,
    required this.number,
    required this.tasks,
    this.isCurrent = false,
  });

  final String title;

  // Shown as "Chapter -3" unless this is the chapter being studied now.
  final int number;
  final List<AssignmentsQuizzesTask> tasks;
  final bool isCurrent;
}
