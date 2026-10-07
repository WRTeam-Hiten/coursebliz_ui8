import 'home_course.dart';

class HomeChapter {
  const HomeChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.isActive,
  });

  final String title;
  final int lectures;
  final int assessments;
  final bool isActive;
}

class HomeRunningCourse {
  const HomeRunningCourse({
    required this.course,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
    required this.chapters,
  });

  // The course itself; Start Learning opens its Course Details.
  final HomeCourse course;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;
  final List<HomeChapter> chapters;

  String get imageAsset => course.imageAsset;
  String get title => course.title;
}
