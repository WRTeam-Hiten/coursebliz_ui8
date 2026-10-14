// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesRepository
// Dummy Assignments & Quizzes data, taken from the Figma design (its spelling
// included). Swapping in a real API only changes this file — the methods keep
// returning the same models.
// ────────────────────────────────────────────────────────────────
import '../models/assignments_quizzes_chapter.dart';
import '../models/assignments_quizzes_task.dart';

class AssignmentsQuizzesRepository {
  const AssignmentsQuizzesRepository();

  List<AssignmentsQuizzesChapter> getChapters() => const [
    AssignmentsQuizzesChapter(
      title: 'Making Interactive Elements',
      number: 2,
      isCurrent: true,
      tasks: [
        AssignmentsQuizzesTask(
          title: 'Make  Addictive UI With Colors',
          kind: AssignmentsQuizzesTaskKind.assignment,
          points: 12,
          dueDate: '12/02/2024',
          submission: _submission,
        ),
        AssignmentsQuizzesTask(
          title: 'Floating Elements | Quiz',
          kind: AssignmentsQuizzesTaskKind.quiz,
          points: 50,
          dueDate: '12/02/2024',
        ),
      ],
    ),
    AssignmentsQuizzesChapter(
      title: 'Prototyping Basics',
      number: 3,
      tasks: [
        AssignmentsQuizzesTask(
          title: 'Draw Prototyping arrows',
          kind: AssignmentsQuizzesTaskKind.assignment,
          points: 50,
          dueDate: '12/02/2024',
          submission: _submission,
          isOpen: true,
        ),
        AssignmentsQuizzesTask(
          title: 'Draw Prototyping arrows',
          kind: AssignmentsQuizzesTaskKind.assignment,
          points: 50,
          dueDate: '12/02/2024',
          submission: _submission,
        ),
      ],
    ),
  ];

  // Figma draws one open assignment; the others open onto the same file,
  // instructions and due date.
  static const AssignmentsQuizzesSubmission _submission =
      AssignmentsQuizzesSubmission(
        fileName: 'Glacier Graphs.pdf',
        fileSize: '1.5 kb',
        description:
            'The Ultimate Course for Figma Advance understanding of '
            'Designers to understand the core design engineering and '
            'phycology fundamentals\n\n'
            'This Course brings you lots of advance skils tip tricks and '
            'master stroke',
        dueDate: '32st July 2024',
      );
}
