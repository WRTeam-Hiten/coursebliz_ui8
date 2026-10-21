// ────────────────────────────────────────────────────────────────
// ExploreRepository
// Explore's data, read from the shared course catalogue
// (CourseCatalogRepository): the "Most Recommended" strip, the "Art & Design"
// section under it (that category's listing, with its filter chips) and the
// search over every course the app lists. Swapping in a real API only changes
// the catalogue; the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/features/explore/models/explore_browse.dart';

class ExploreRepository {
  const ExploreRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  /// The browse view: the "Most Recommended" courses and the Art & Design
  /// listing, fetched together after the network delay (AppDelays.network).
  /// Throws whatever the catalogue throws when either cannot be loaded.
  Future<ExploreBrowse> fetchBrowse() async {
    final (recommended, listing) = await (
      _catalog.fetchRecommendedCourses(),
      _catalog.fetchListing(CategoryIds.artDesign),
    ).wait;
    return ExploreBrowse(recommended: recommended, listing: listing);
  }

  /// The courses whose title contains [query] (ignoring case; an empty one
  /// takes every course) and that pass [filter], out of every course the app
  /// lists, after the network delay. A course listed in several places comes
  /// once. Throws whatever the catalogue throws when the search fails.
  Future<List<Course>> searchCourses({
    String query = '',
    CourseFilter filter = CourseFilter.none,
  }) => _catalog.searchCourses(query: query, filter: filter);
}
