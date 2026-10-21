import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_lesson.dart';

// The lecture playing in the player and the ones lined up behind it.
@immutable
class MyCourseNowPlaying {
  const MyCourseNowPlaying({required this.title, required this.lessons});

  final String title;
  final List<MyCourseLesson> lessons;

  MyCourseNowPlaying copyWith({String? title, List<MyCourseLesson>? lessons}) =>
      MyCourseNowPlaying(
        title: title ?? this.title,
        lessons: lessons ?? this.lessons,
      );

  @override
  bool operator ==(Object other) =>
      other is MyCourseNowPlaying &&
      other.title == title &&
      listEquals(other.lessons, lessons);

  @override
  int get hashCode => Object.hash(title, Object.hashAll(lessons));
}
