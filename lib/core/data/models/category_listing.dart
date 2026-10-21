import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_facts.dart';
import 'package:foxora/core/data/models/course_filter.dart';

// What one category's course listing shows: its title, its filter chips and
// its course cards, with what the chips and the filter sheet know about each
// card ([facts], by Course.favoriteKey; a listing built from another
// section's cards may have none).
@immutable
class CategoryListing {
  const CategoryListing({
    required this.title,
    required this.filters,
    required this.courses,
    this.facts = const {},
  });

  final String title;
  final List<String> filters;
  final List<Course> courses;
  final Map<String, CourseFacts> facts;

  CourseFacts? factsOf(Course course) => facts[course.favoriteKey];

  // The courses the listing shows for the chip [topic] (null: every topic),
  // the search [query] (matched against the title, ignoring case) and the
  // sheet's [filter], in the listing's order.
  List<Course> coursesMatching({
    String? topic,
    String query = '',
    CourseFilter filter = CourseFilter.none,
  }) {
    final needle = query.trim().toLowerCase();
    return [
      for (final course in courses)
        if ((topic == null ||
                (factsOf(course)?.topics.contains(topic) ?? false)) &&
            course.title.toLowerCase().contains(needle) &&
            filter.matches(course, factsOf(course)))
          course,
    ];
  }

  CategoryListing copyWith({
    String? title,
    List<String>? filters,
    List<Course>? courses,
    Map<String, CourseFacts>? facts,
  }) => CategoryListing(
    title: title ?? this.title,
    filters: filters ?? this.filters,
    courses: courses ?? this.courses,
    facts: facts ?? this.facts,
  );

  @override
  bool operator ==(Object other) =>
      other is CategoryListing &&
      other.title == title &&
      listEquals(other.filters, filters) &&
      listEquals(other.courses, courses) &&
      mapEquals(other.facts, facts);

  @override
  int get hashCode => Object.hash(
    title,
    Object.hashAll(filters),
    Object.hashAll(courses),
    Object.hashAllUnordered(facts.keys),
  );
}
