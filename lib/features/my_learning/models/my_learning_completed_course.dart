import 'my_learning_course.dart';

// What a finished course's card offers next.
enum MyLearningCourseAction { claimCertificate, editReview, rateNow }

class MyLearningCompletedCourse extends MyLearningCourse {
  const MyLearningCompletedCourse({
    required super.imageAsset,
    required super.title,
    required super.completedChapters,
    required super.totalChapters,
    required super.hoursLeft,
    required this.action,
    required this.iconAsset,
  });

  final MyLearningCourseAction action;

  // The icon on the square button beside the action.
  final String iconAsset;
}
