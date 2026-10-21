// ────────────────────────────────────────────────────────────────
// HomeRepository
// Where the Home tab's content comes from: its own demo data (HomeData) and
// the course cards of the shared course catalogue (CourseCatalogRepository),
// so every screen shows the same courses. Swapping in a real API only changes
// the method bodies.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/features/home/models/home_content.dart';
import 'package:foxora/features/home/repositories/home_data.dart';

class HomeRepository {
  const HomeRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  /// Everything the Home tab shows: the learner, the featured courses, the
  /// category grid, the running course, the course list, the top instructors
  /// and the recommended courses, each list in display order. Throws when
  /// the data cannot be loaded.
  Future<HomeContent> fetchHome() async {
    final (_, featured, courses, recommended) = await (
      Future<void>.delayed(AppDelays.network),
      _catalog.fetchFeaturedCourses(),
      _catalog.fetchHomeCourses(),
      _catalog.fetchRecommendedCourses(),
    ).wait;

    return HomeContent(
      user: HomeData.user,
      featuredCourses: featured,
      categories: HomeData.categories,
      runningCourse: HomeData.runningCourse,
      courses: courses,
      instructors: HomeData.instructors,
      recommendedCourses: recommended,
    );
  }
}
