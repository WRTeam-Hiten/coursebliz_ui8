// ────────────────────────────────────────────────────────────────
// FavoriteCoursesRepository
// A favorite is only a key (Course.favoriteKey) in FavoritesService, so the
// course behind it is looked up in the shared course catalogue
// (CourseCatalogRepository). Swapping in a real API only changes the
// catalogue; the method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/course.dart';

class FavoriteCoursesRepository {
  const FavoriteCoursesRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  /// The courses behind the favorite [keys], in the order given, after the
  /// network delay. A key no course has is skipped; no keys give an empty
  /// list. Throws whatever the catalogue throws when it cannot be reached.
  Future<List<Course>> fetchCourses(List<String> keys) =>
      _catalog.fetchCoursesByKeys(keys);
}
