import 'my_course_lesson.dart';

// What the "Chapter Details" sheet lists for one chapter: its lectures and how
// many assessments follow them.
class MyCourseChapterDetails {
  const MyCourseChapterDetails({
    required this.lessons,
    required this.assessments,
  });

  final List<MyCourseLesson> lessons;
  final int assessments;

  int get lectures => lessons.length;
}
