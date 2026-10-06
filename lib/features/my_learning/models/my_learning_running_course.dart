import '../../home/models/home_running_course.dart';
import 'my_learning_course.dart';

class MyLearningRunningCourse extends MyLearningCourse {
  const MyLearningRunningCourse({
    required super.imageAsset,
    required super.title,
    required super.completedChapters,
    required super.totalChapters,
    required super.hoursLeft,
    required this.chapter,
  });

  // The chapter the learner is on, shown under the course's stats.
  final HomeChapter chapter;
}
