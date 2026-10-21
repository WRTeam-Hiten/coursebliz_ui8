import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_course.dart';

/// A course on the Running tab, with the chapter the learner is on and the
/// catalogue course its play button opens in My Course.
@immutable
class MyLearningRunningCourse {
  const MyLearningRunningCourse({
    required this.course,
    required this.chapter,
    required this.catalogCourse,
  });

  final MyLearningCourse course;

  /// The chapter the learner is on, shown under the course's stats.
  final ChapterProgress chapter;

  /// The catalogue course, enrolled, that My Course plays.
  final Course catalogCourse;

  MyLearningRunningCourse copyWith({
    MyLearningCourse? course,
    ChapterProgress? chapter,
    Course? catalogCourse,
  }) => MyLearningRunningCourse(
    course: course ?? this.course,
    chapter: chapter ?? this.chapter,
    catalogCourse: catalogCourse ?? this.catalogCourse,
  );

  @override
  bool operator ==(Object other) =>
      other is MyLearningRunningCourse &&
      other.course == course &&
      other.chapter == chapter &&
      other.catalogCourse == catalogCourse;

  @override
  int get hashCode => Object.hash(course, chapter, catalogCourse);
}
