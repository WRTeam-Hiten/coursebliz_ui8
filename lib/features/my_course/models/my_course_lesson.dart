import 'package:flutter/foundation.dart';

// One lecture of a chapter.
@immutable
class MyCourseLesson {
  const MyCourseLesson({
    required this.title,
    required this.duration,
    this.isUpNext = false,
  });

  final String title;
  final Duration duration;

  // The lecture that plays after the current one ("Up-Next").
  final bool isUpNext;

  MyCourseLesson copyWith({
    String? title,
    Duration? duration,
    bool? isUpNext,
  }) => MyCourseLesson(
    title: title ?? this.title,
    duration: duration ?? this.duration,
    isUpNext: isUpNext ?? this.isUpNext,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseLesson &&
      other.title == title &&
      other.duration == duration &&
      other.isUpNext == isUpNext;

  @override
  int get hashCode => Object.hash(title, duration, isUpNext);
}
