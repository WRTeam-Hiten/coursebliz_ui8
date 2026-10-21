import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';

// What the "Chapter Details" sheet lists for one chapter: its lectures and how
// many assessments follow them.
@immutable
class MyCourseChapterDetails {
  const MyCourseChapterDetails({
    required this.lessons,
    required this.assessments,
  });

  final List<MyCourseLesson> lessons;
  final int assessments;

  int get lectures => lessons.length;

  MyCourseChapterDetails copyWith({
    List<MyCourseLesson>? lessons,
    int? assessments,
  }) => MyCourseChapterDetails(
    lessons: lessons ?? this.lessons,
    assessments: assessments ?? this.assessments,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseChapterDetails &&
      listEquals(other.lessons, lessons) &&
      other.assessments == assessments;

  @override
  int get hashCode => Object.hash(Object.hashAll(lessons), assessments);
}
