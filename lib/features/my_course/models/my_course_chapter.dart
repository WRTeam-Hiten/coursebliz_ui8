enum MyCourseChapterStatus { completed, inProgress, locked }

class MyCourseChapter {
  const MyCourseChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.status,
  });

  final String title;
  final int lectures;
  final int assessments;
  final MyCourseChapterStatus status;
}
