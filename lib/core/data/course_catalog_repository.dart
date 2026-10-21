// ────────────────────────────────────────────────────────────────
// CourseCatalogRepository
// The one place the app's course cards come from: Home's featured, course list
// and recommended cards, every category's listing, search over all of them and
// lookups by id or favorite key (Favorites, Instructor Details, My Streak).
// The data is CourseCatalogData; swapping in a real API only changes this
// file — the methods keep returning the same models.
//
// Every public method returns a Future and waits the simulated network
// latency (AppDelays.network) before it answers, like a real request would;
// the private helpers below them read the demo data.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_catalog_data.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_facts.dart';
import 'package:foxora/core/data/models/course_filter.dart';

class CourseCatalogRepository {
  const CourseCatalogRepository();

  // ── API ──

  /// Home's featured courses, in display order.
  Future<List<Course>> fetchFeaturedCourses() async {
    await Future<void>.delayed(AppDelays.network);
    return _getFeaturedCourses();
  }

  /// Home's course list, in display order.
  Future<List<Course>> fetchHomeCourses() async {
    await Future<void>.delayed(AppDelays.network);
    return _getHomeCourses();
  }

  /// The "Most Recommended" courses Home and Explore show, in display order.
  Future<List<Course>> fetchRecommendedCourses() async {
    await Future<void>.delayed(AppDelays.network);
    return _getRecommendedCourses();
  }

  /// The listing of the category [categoryId] names; Art & Design when the id
  /// is null or unknown.
  Future<CategoryListing> fetchListing(String? categoryId) async {
    await Future<void>.delayed(AppDelays.network);
    return _getListing(categoryId);
  }

  /// The courses behind the favorite [keys], in the order given; a key no
  /// course has is skipped.
  Future<List<Course>> fetchCoursesByKeys(List<String> keys) async {
    await Future<void>.delayed(AppDelays.network);
    return _getCoursesByKeys(keys);
  }

  /// The courses with the given [ids], in the order given; an id no course
  /// has is skipped.
  Future<List<Course>> fetchCoursesByIds(List<String> ids) async {
    await Future<void>.delayed(AppDelays.network);
    return getCoursesByIds(ids);
  }

  /// The courses whose title contains [query] (ignoring case; an empty one
  /// takes every course) and that pass [filter]. A course listed in several
  /// places comes once.
  Future<List<Course>> searchCourses({
    String query = '',
    CourseFilter filter = CourseFilter.none,
  }) async {
    await Future<void>.delayed(AppDelays.network);
    return _search(query: query, filter: filter);
  }

  // ── Demo data lookups ──

  /// Home's featured courses, at once.
  List<Course> _getFeaturedCourses() => CourseCatalogData.featured;

  /// Home's course list, at once.
  List<Course> _getHomeCourses() => CourseCatalogData.homeCourses;

  /// The "Most Recommended" courses, at once.
  List<Course> _getRecommendedCourses() => CourseCatalogData.recommended;

  /// The listing of the category [categoryId] names, at once. Art & Design,
  /// the Figma frame, is what a null or unknown id gets.
  CategoryListing _getListing(String? categoryId) {
    final id = CourseCatalogData.listings.containsKey(categoryId)
        ? categoryId!
        : CategoryIds.artDesign;
    return CourseCatalogData.listings[id]!.toListing(id);
  }

  /// Every category's listing, in display order.
  List<CategoryListing> _getAllListings() => [
    for (final MapEntry(:key, :value) in CourseCatalogData.listings.entries)
      value.toListing(key),
  ];

  /// The courses behind the favorite [keys], in the order given, at once.
  List<Course> _getCoursesByKeys(List<String> keys) {
    final byKey = <String, Course>{};
    for (final course in _allCourses()) {
      byKey.putIfAbsent(course.favoriteKey, () => course);
    }
    return [for (final key in keys) ?byKey[key]];
  }

  /// The courses with the given [ids], in the order given, at once.
  List<Course> getCoursesByIds(List<String> ids) {
    final byId = <String, Course>{};
    for (final course in _allCourses()) {
      if (course.id case final id?) byId.putIfAbsent(id, () => course);
    }
    return [for (final id in ids) ?byId[id]];
  }

  /// The search [searchCourses] runs, at once.
  List<Course> _search({
    String query = '',
    CourseFilter filter = CourseFilter.none,
  }) {
    final needle = query.trim().toLowerCase();
    final seen = <String>{};

    return [
      for (final (course, facts) in _searchable())
        if (seen.add(course.title.toLowerCase()) &&
            course.title.toLowerCase().contains(needle) &&
            filter.matches(course, facts))
          course,
    ];
  }

  // Every course card, Home's lists first, then each category listing's.
  Iterable<Course> _allCourses() sync* {
    yield* CourseCatalogData.featured;
    yield* CourseCatalogData.homeCourses;
    yield* CourseCatalogData.recommended;
    for (final listing in CourseCatalogData.listings.values) {
      for (final entry in listing.courses) {
        yield entry.course;
      }
    }
  }

  // What search runs over, with what the filters know about each card: the
  // recommended courses, each category listing's and Home's featured ones
  // (which carry no facts).
  Iterable<(Course, CourseFacts?)> _searchable() sync* {
    for (final course in CourseCatalogData.recommended) {
      yield (course, CourseCatalogData.recommendedFacts[course.id]);
    }
    for (final listing in _getAllListings()) {
      for (final course in listing.courses) {
        yield (course, listing.factsOf(course));
      }
    }
    for (final course in CourseCatalogData.featured) {
      yield (course, null);
    }
  }
}
