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
    this.isOpen = false,
  });

  final String title;
  final AssignmentsQuizzesTaskKind kind;
  final int points;
  final String dueDate;

  // What the row opens under itself when it is tapped; a quiz has none.
  final AssignmentsQuizzesSubmission? submission;

  // Whether the row starts open (its chevron points up), as Figma draws the
  // first assignment of Prototyping Basics.
  final bool isOpen;
}
