// ────────────────────────────────────────────────────────────────
// FavoriteCoursesRepository
// Dummy Favorite Courses data. A favorite is only a key (HomeCourse.favoriteKey)
// in FavoritesController, so the course behind it is looked up in the courses
// the app lists (Home, Explore, the category listings). Swapping in a real API
// only changes this file — the method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../category_courses/repositories/data_repository.dart';
import '../../explore/repositories/data_repository.dart';
import '../../home/models/home_course.dart';
import '../../home/repositories/data_repository.dart';

class FavoriteCoursesRepository {
  const FavoriteCoursesRepository();

  // The courses behind [keys], in the order given. A key no list knows is
  // skipped.
  List<HomeCourse> getCourses(List<String> keys) {
    final catalog = <String, HomeCourse>{};
    for (final course in _allCourses()) {
      catalog.putIfAbsent(course.favoriteKey, () => course);
    }

    return [for (final key in keys) ?catalog[key]];
  }

  List<HomeCourse> _allCourses() {
    const home = HomeRepository();
    const explore = ExploreRepository();

    return [
      ...home.getFeaturedCourses(),
      ...home.getCourses(),
      ...home.getRecommendedCourses(),
      ...explore.getRecommendedCourses(),
      ...explore.getCategoryCourses(),
      ...const CategoryCoursesRepository().getAllCourses(),
    ];
  }
}
