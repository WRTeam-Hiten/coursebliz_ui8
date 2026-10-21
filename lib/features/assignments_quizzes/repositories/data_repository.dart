// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesRepository
// Demo Assignments & Quizzes, laid out like the Figma design. Swapping in a
// real API only changes this file; the method keeps returning the same
// models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_chapter.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_submission.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_task.dart';

class AssignmentsQuizzesRepository {
  const AssignmentsQuizzesRepository();

  static const int _kb = 1024;
  static const int _mb = _kb * _kb;

  /// The course's chapters with their assignments and quizzes, the current
  /// chapter first, after the network delay. An empty list means the course
  /// has none. Throws when the server cannot be reached.
  Future<List<AssignmentsQuizzesChapter>> fetchChapters() async {
    await Future<void>.delayed(AppDelays.network);
    return [
      AssignmentsQuizzesChapter(
        title: 'Making Interactive Elements',
        number: 2,
        isCurrent: true,
        tasks: [
          AssignmentsQuizzesTask(
            title: 'Make Addictive UI With Colors',
            kind: AssignmentsQuizzesTaskKind.assignment,
            points: 20,
            dueDate: DateTime(2026, 10, 24),
            submission: const AssignmentsQuizzesSubmission(
              fileName: 'Glacier Graphs.pdf',
              fileSizeBytes: _mb * 3 ~/ 2,
              description:
                  'Redesign the Glacier Graphs dashboard with a color palette '
                  'that guides the eye to the most important numbers\n\n'
                  'Submit one light and one dark screen, with a short note on '
                  'why you picked each color',
            ),
          ),
          AssignmentsQuizzesTask(
            title: 'Floating Elements | Quiz',
            kind: AssignmentsQuizzesTaskKind.quiz,
            points: 50,
            dueDate: DateTime(2026, 10, 27),
          ),
        ],
      ),
      AssignmentsQuizzesChapter(
        title: 'Prototyping Basics',
        number: 3,
        tasks: [
          AssignmentsQuizzesTask(
            title: 'Draw Prototyping Arrows',
            kind: AssignmentsQuizzesTaskKind.assignment,
            points: 30,
            dueDate: DateTime(2026, 11, 3),
            submission: const AssignmentsQuizzesSubmission(
              fileName: 'Prototype Flow Kit.fig',
              fileSizeBytes: _mb * 62 ~/ 10,
              description:
                  'Connect the five onboarding screens in the kit with '
                  'prototype arrows, from the splash screen to the home '
                  'screen\n\n'
                  'Use smart animate for at least one transition and share '
                  'the prototype link',
            ),
            isOpen: true,
          ),
          AssignmentsQuizzesTask(
            title: 'Build a Clickable Checkout Flow',
            kind: AssignmentsQuizzesTaskKind.assignment,
            points: 40,
            dueDate: DateTime(2026, 11, 10),
            submission: const AssignmentsQuizzesSubmission(
              fileName: 'Checkout Wireframes.pdf',
              fileSizeBytes: _mb * 23 ~/ 10,
              description:
                  'Turn the checkout wireframes into a clickable prototype '
                  'with cart, address and payment steps\n\n'
                  'Add an error state for a declined card and record a short '
                  'walkthrough',
            ),
          ),
        ],
      ),
    ];
  }
}
