import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_chapter_details.dart';

// Where an enrolled course's chapter stands.
enum MyCourseChapterStatus { completed, inProgress, locked }

// One chapter on the My Progress tab.
@immutable
class MyCourseChapter {
  const MyCourseChapter({
    required this.title,
    required this.lectures,
    required this.assessments,
    required this.status,
    this.details,
  });

  final String title;
  final int lectures;
  final int assessments;
  final MyCourseChapterStatus status;

  // The lectures behind the chapter's round button; null when the chapter
  // has none to list (its button is then drawn still).
  final MyCourseChapterDetails? details;

  MyCourseChapter copyWith({
    String? title,
    int? lectures,
    int? assessments,
    MyCourseChapterStatus? status,
    MyCourseChapterDetails? details,
  }) => MyCourseChapter(
    title: title ?? this.title,
    lectures: lectures ?? this.lectures,
    assessments: assessments ?? this.assessments,
    status: status ?? this.status,
    details: details ?? this.details,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseChapter &&
      other.title == title &&
      other.lectures == lectures &&
      other.assessments == assessments &&
      other.status == status &&
      other.details == details;

  @override
  int get hashCode =>
      Object.hash(title, lectures, assessments, status, details);
}
