enum AssignmentsQuizzesTaskKind { assignment, quiz }

// What an open assignment shows under its row: the resource file, the
// instructions and the upload button. The button's "My Submission" sheet shows
// the date the submission is due.
class AssignmentsQuizzesSubmission {
  const AssignmentsQuizzesSubmission({
    required this.fileName,
    required this.fileSize,
    required this.description,
    required this.dueDate,
  });

  final String fileName;
  final String fileSize;
  final String description;
  final String dueDate;
}

class AssignmentsQuizzesTask {
  const AssignmentsQuizzesTask({
    required this.title,
    required this.kind,
    required this.points,
    required this.dueDate,
    this.submission,
  });

  final String title;
  final AssignmentsQuizzesTaskKind kind;
  final int points;
  final String dueDate;

  // Only an open assignment has one; its row's chevron points up.
  final AssignmentsQuizzesSubmission? submission;

  bool get isExpanded => submission != null;
}
