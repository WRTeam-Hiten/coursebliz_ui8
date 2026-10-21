// ────────────────────────────────────────────────────────────────
// CategoryCoursesRepository
// The category listings (title, filter chips and course cards with what the
// filters know about each), read from the shared course catalogue
// (CourseCatalogRepository) so every screen shows the same courses. Swapping
// in a real API only changes the catalogue; the method keeps returning the
// same model.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/category_listing.dart';

class CategoryCoursesRepository {
  const CategoryCoursesRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  /// The listing of the category [categoryId] names (Art & Design when the
  /// catalogue has no such category), after the network delay
  /// (AppDelays.network). Throws whatever the catalogue throws when the
  /// listing cannot be loaded.
  Future<CategoryListing> fetchListing(String categoryId) =>
      _catalog.fetchListing(categoryId);
}
