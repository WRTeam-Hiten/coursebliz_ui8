import 'my_course_chapter_details.dart';

enum MyCourseChapterStatus { completed, inProgress, locked }

class MyCourseChapter {
  const MyCourseChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.status,
    this.details,
  });

  final String title;
  final int lectures;
  final int assessments;
  final MyCourseChapterStatus status;

  // The lectures behind the chapter's round button; null while Figma draws
  // none for the chapter (its button then does nothing).
  final MyCourseChapterDetails? details;
}
