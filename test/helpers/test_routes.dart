// ────────────────────────────────────────────────────────────────
// testRoutes
// Every route in AppRoutes with the arguments a real tap would open it with,
// built from the demo repositories. Tests open each one directly.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/course_details_repository.dart';
import 'package:foxora/core/routes/app_routes.dart';

/// A route and how to build the arguments it is opened with.
class TestRoute {
  const TestRoute(this.route, [this.arguments = _none]);

  final String route;
  final Future<Object?> Function() arguments;

  static Future<Object?> _none() async => null;
}

const _catalog = CourseCatalogRepository();
const _details = CourseDetailsRepository();

Future<Object?> _firstCourse() async =>
    (await _catalog.fetchHomeCourses()).first;

Future<Object?> _courseDetails() async =>
    _details.fetchCourseDetails((await _catalog.fetchHomeCourses()).first);

Future<Object?> _instructor() async =>
    (await _details.fetchCourseDetails(null)).instructor;

Future<Object?> _listing() async => _catalog.fetchListing(null);

/// Every routed screen (the splash and onboarding play on their own clocks and
/// are covered too).
final List<TestRoute> testRoutes = [
  const TestRoute(AppRoutes.splash),
  const TestRoute(AppRoutes.onboarding),
  const TestRoute(AppRoutes.login),
  const TestRoute(AppRoutes.createAccount),
  const TestRoute(AppRoutes.resetLinkSent),
  const TestRoute(AppRoutes.home),
  const TestRoute(AppRoutes.favoriteCourses),
  const TestRoute(AppRoutes.notifications),
  const TestRoute(AppRoutes.purchaseHistory),
  const TestRoute(AppRoutes.myStreak),
  const TestRoute(AppRoutes.streakCelebration),
  const TestRoute(AppRoutes.categoryCourses, _listing),
  const TestRoute(AppRoutes.allCategories),
  const TestRoute(AppRoutes.allInstructors),
  const TestRoute(AppRoutes.instructorDetails, _instructor),
  const TestRoute(AppRoutes.checkout, _firstCourse),
  const TestRoute(AppRoutes.myCourse, _firstCourse),
  const TestRoute(AppRoutes.courseDetails, _firstCourse),
  const TestRoute(AppRoutes.courseInfo, _courseDetails),
  const TestRoute(AppRoutes.ratingsReviews, _courseDetails),
  const TestRoute(AppRoutes.assignmentsQuizzes),
  const TestRoute(AppRoutes.resources),
];
