import 'package:flutter/foundation.dart';

@immutable
class CourseDetailsChapter {
  const CourseDetailsChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.isLocked,
  });

  final String title;
  final int lectures;
  final int assessments;

  // A locked chapter shows a lock; an unlocked one the play button.
  final bool isLocked;

  CourseDetailsChapter copyWith({
    String? title,
    int? lectures,
    int? assessments,
    bool? isLocked,
  }) => CourseDetailsChapter(
    title: title ?? this.title,
    lectures: lectures ?? this.lectures,
    assessments: assessments ?? this.assessments,
    isLocked: isLocked ?? this.isLocked,
  );

  @override
  bool operator ==(Object other) =>
      other is CourseDetailsChapter &&
      other.title == title &&
      other.lectures == lectures &&
      other.assessments == assessments &&
      other.isLocked == isLocked;

  @override
  int get hashCode => Object.hash(title, lectures, assessments, isLocked);
}
