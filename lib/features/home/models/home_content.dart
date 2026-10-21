import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/models/home_user.dart';

/// Everything the Home tab shows, loaded in one go.
@immutable
class HomeContent {
  const HomeContent({
    required this.user,
    required this.featuredCourses,
    required this.categories,
    required this.runningCourse,
    required this.courses,
    required this.instructors,
    required this.recommendedCourses,
  });

  final HomeUser user;
  final List<Course> featuredCourses;
  final List<HomeCategory> categories;

  /// The course the learner is taking ("Keep it Up").
  final RunningCourse runningCourse;
  final List<Course> courses;
  final List<Instructor> instructors;
  final List<Course> recommendedCourses;

  HomeContent copyWith({
    HomeUser? user,
    List<Course>? featuredCourses,
    List<HomeCategory>? categories,
    RunningCourse? runningCourse,
    List<Course>? courses,
    List<Instructor>? instructors,
    List<Course>? recommendedCourses,
  }) => HomeContent(
    user: user ?? this.user,
    featuredCourses: featuredCourses ?? this.featuredCourses,
    categories: categories ?? this.categories,
    runningCourse: runningCourse ?? this.runningCourse,
    courses: courses ?? this.courses,
    instructors: instructors ?? this.instructors,
    recommendedCourses: recommendedCourses ?? this.recommendedCourses,
  );

  @override
  bool operator ==(Object other) =>
      other is HomeContent &&
      other.user == user &&
      listEquals(other.featuredCourses, featuredCourses) &&
      listEquals(other.categories, categories) &&
      other.runningCourse == runningCourse &&
      listEquals(other.courses, courses) &&
      listEquals(other.instructors, instructors) &&
      listEquals(other.recommendedCourses, recommendedCourses);

  @override
  int get hashCode => Object.hash(
    user,
    Object.hashAll(featuredCourses),
    Object.hashAll(categories),
    runningCourse,
    Object.hashAll(courses),
    Object.hashAll(instructors),
    Object.hashAll(recommendedCourses),
  );
}
