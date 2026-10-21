import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_facts.dart';
import 'package:foxora/core/data/models/course_filter_options.dart';

// What the Explore filter sheet hands back on Apply: the picks of each tab.
// An empty set or a null pick leaves that tab out; [none] lets every course
// through.
@immutable
class CourseFilter {
  const CourseFilter({
    this.categoryIds = const {},
    this.price,
    this.level,
    this.languages = const {},
    this.duration,
  });

  static const CourseFilter none = CourseFilter();

  // CategoryIds values.
  final Set<String> categoryIds;
  final PriceRange? price;
  final CourseLevel? level;
  final Set<String> languages;
  final DurationRange? duration;

  bool get isEmpty =>
      categoryIds.isEmpty &&
      price == null &&
      level == null &&
      languages.isEmpty &&
      duration == null;

  // Whether [course] passes every tab that has a pick. Its price and length
  // come from the card; the rest from [facts], so a course with none passes
  // only while no category, level or language is picked.
  bool matches(Course course, CourseFacts? facts) {
    final price = this.price;
    final duration = this.duration;
    final level = this.level;
    if (price != null && !price.contains(course.price)) return false;
    if (duration != null && !duration.contains(course.durationDays)) {
      return false;
    }
    if (categoryIds.isNotEmpty && !categoryIds.contains(facts?.categoryId)) {
      return false;
    }
    if (level != null && facts?.level != level) return false;
    if (languages.isNotEmpty && !languages.contains(facts?.language)) {
      return false;
    }
    return true;
  }

  @override
  bool operator ==(Object other) =>
      other is CourseFilter &&
      setEquals(other.categoryIds, categoryIds) &&
      other.price == price &&
      other.level == level &&
      setEquals(other.languages, languages) &&
      other.duration == duration;

  @override
  int get hashCode => Object.hash(
    Object.hashAllUnordered(categoryIds),
    price,
    level,
    Object.hashAllUnordered(languages),
    duration,
  );

  CourseFilter copyWith({
    Set<String>? categoryIds,
    PriceRange? price,
    CourseLevel? level,
    Set<String>? languages,
    DurationRange? duration,
  }) => CourseFilter(
    categoryIds: categoryIds ?? this.categoryIds,
    price: price ?? this.price,
    level: level ?? this.level,
    languages: languages ?? this.languages,
    duration: duration ?? this.duration,
  );
}
