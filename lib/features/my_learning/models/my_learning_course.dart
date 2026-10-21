import 'package:flutter/foundation.dart';

/// What both tabs' cards show of a course: its thumbnail, title and progress.
@immutable
class MyLearningCourse {
  const MyLearningCourse({
    required this.imageAsset,
    required this.title,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
    this.courseId,
  });

  final String imageAsset;
  final String title;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;

  /// The catalogue course's id (see CourseIds), when it has one.
  final String? courseId;

  MyLearningCourse copyWith({
    String? imageAsset,
    String? title,
    int? completedChapters,
    int? totalChapters,
    int? hoursLeft,
    String? courseId,
  }) => MyLearningCourse(
    imageAsset: imageAsset ?? this.imageAsset,
    title: title ?? this.title,
    completedChapters: completedChapters ?? this.completedChapters,
    totalChapters: totalChapters ?? this.totalChapters,
    hoursLeft: hoursLeft ?? this.hoursLeft,
    courseId: courseId ?? this.courseId,
  );

  @override
  bool operator ==(Object other) =>
      other is MyLearningCourse &&
      other.imageAsset == imageAsset &&
      other.title == title &&
      other.completedChapters == completedChapters &&
      other.totalChapters == totalChapters &&
      other.hoursLeft == hoursLeft &&
      other.courseId == courseId;

  @override
  int get hashCode => Object.hash(
    imageAsset,
    title,
    completedChapters,
    totalChapters,
    hoursLeft,
  );
}
