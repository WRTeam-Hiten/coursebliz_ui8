import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_details.dart';

// The Course Info tab's course: the card it was bought on and the details
// behind it, so the card and the page it opens always agree.
@immutable
class MyCourseInfo {
  const MyCourseInfo({required this.course, required this.details});

  // The course that was bought (its days and students, and what Enroll Now
  // checks out).
  final Course course;

  // What the card opens, and where its image, title and rating come from.
  final CourseDetails details;

  String get imageAsset => details.imageAsset;
  String get title => details.title;
  double get rating => details.rating;
  int get ratingsCount => details.ratingsCount;
  int get durationDays => course.durationDays;
  int get students => course.students;

  MyCourseInfo copyWith({Course? course, CourseDetails? details}) =>
      MyCourseInfo(
        course: course ?? this.course,
        details: details ?? this.details,
      );

  @override
  bool operator ==(Object other) =>
      other is MyCourseInfo &&
      other.course == course &&
      other.details == details;

  @override
  int get hashCode => Object.hash(course, details);
}
