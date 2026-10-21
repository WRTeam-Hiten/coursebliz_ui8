import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_learning/models/my_learning_completed_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_running_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_share_target.dart';

/// Everything the My Learning tab shows, loaded in one go: both tabs' courses
/// and the networks the certificate dialog offers.
@immutable
class MyLearningContent {
  const MyLearningContent({
    required this.runningCourses,
    required this.completedCourses,
    required this.shareTargets,
  });

  final List<MyLearningRunningCourse> runningCourses;
  final List<MyLearningCompletedCourse> completedCourses;
  final List<MyLearningShareTarget> shareTargets;

  MyLearningContent copyWith({
    List<MyLearningRunningCourse>? runningCourses,
    List<MyLearningCompletedCourse>? completedCourses,
    List<MyLearningShareTarget>? shareTargets,
  }) => MyLearningContent(
    runningCourses: runningCourses ?? this.runningCourses,
    completedCourses: completedCourses ?? this.completedCourses,
    shareTargets: shareTargets ?? this.shareTargets,
  );

  @override
  bool operator ==(Object other) =>
      other is MyLearningContent &&
      listEquals(other.runningCourses, runningCourses) &&
      listEquals(other.completedCourses, completedCourses) &&
      listEquals(other.shareTargets, shareTargets);

  @override
  int get hashCode => Object.hash(
    Object.hashAll(runningCourses),
    Object.hashAll(completedCourses),
    Object.hashAll(shareTargets),
  );
}
