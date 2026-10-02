class CourseDetailsChapter {
  const CourseDetailsChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.isLocked,
  });

  final String title;
  final int lectures;
  final int assessments;

  // A locked chapter shows a lock; an unlocked one the play button.
  final bool isLocked;
}
