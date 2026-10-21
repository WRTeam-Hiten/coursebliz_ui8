import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course_filter_options.dart';

// What the filters know about a course beyond its card: its category (a
// CategoryIds value), level, teaching language and the topics its listing's
// filter chips pick it by ("Figma", "Canva").
@immutable
class CourseFacts {
  const CourseFacts({
    required this.categoryId,
    required this.level,
    this.language = 'English',
    this.topics = const {},
  });

  final String categoryId;
  final CourseLevel level;

  // Content from the backend, not a translation key.
  final String language;
  final Set<String> topics;

  CourseFacts copyWith({
    String? categoryId,
    CourseLevel? level,
    String? language,
    Set<String>? topics,
  }) => CourseFacts(
    categoryId: categoryId ?? this.categoryId,
    level: level ?? this.level,
    language: language ?? this.language,
    topics: topics ?? this.topics,
  );

  @override
  bool operator ==(Object other) =>
      other is CourseFacts &&
      other.categoryId == categoryId &&
      other.level == level &&
      other.language == language &&
      setEquals(other.topics, topics);

  @override
  int get hashCode =>
      Object.hash(categoryId, level, language, Object.hashAllUnordered(topics));
}
