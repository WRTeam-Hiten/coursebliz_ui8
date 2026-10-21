import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';

@immutable
class ChapterProgress {
  const ChapterProgress({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.isActive,
  });

  final String title;
  final int lectures;
  final int assessments;
  final bool isActive;

  ChapterProgress copyWith({
    String? title,
    int? lectures,
    int? assessments,
    bool? isActive,
  }) => ChapterProgress(
    title: title ?? this.title,
    lectures: lectures ?? this.lectures,
    assessments: assessments ?? this.assessments,
    isActive: isActive ?? this.isActive,
  );

  @override
  bool operator ==(Object other) =>
      other is ChapterProgress &&
      other.title == title &&
      other.lectures == lectures &&
      other.assessments == assessments &&
      other.isActive == isActive;

  @override
  int get hashCode => Object.hash(title, lectures, assessments, isActive);
}

@immutable
class RunningCourse {
  const RunningCourse({
    required this.course,
    required this.completedChapters,
    required this.totalChapters,
    required this.hoursLeft,
    required this.chapters,
  });

  // The course itself; Start Learning opens its Course Details.
  final Course course;
  final int completedChapters;
  final int totalChapters;
  final int hoursLeft;
  final List<ChapterProgress> chapters;

  String get imageAsset => course.imageAsset;
  String get title => course.title;

  RunningCourse copyWith({
    Course? course,
    int? completedChapters,
    int? totalChapters,
    int? hoursLeft,
    List<ChapterProgress>? chapters,
  }) => RunningCourse(
    course: course ?? this.course,
    completedChapters: completedChapters ?? this.completedChapters,
    totalChapters: totalChapters ?? this.totalChapters,
    hoursLeft: hoursLeft ?? this.hoursLeft,
    chapters: chapters ?? this.chapters,
  );

  @override
  bool operator ==(Object other) =>
      other is RunningCourse &&
      other.course == course &&
      other.completedChapters == completedChapters &&
      other.totalChapters == totalChapters &&
      other.hoursLeft == hoursLeft &&
      listEquals(other.chapters, chapters);

  @override
  int get hashCode => Object.hash(
    course,
    completedChapters,
    totalChapters,
    hoursLeft,
    Object.hashAll(chapters),
  );
}
