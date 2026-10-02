import 'my_course_lesson.dart';

class MyCourseNowPlaying {
  const MyCourseNowPlaying({required this.title, required this.lessons});

  final String title;
  final List<MyCourseLesson> lessons;
}
