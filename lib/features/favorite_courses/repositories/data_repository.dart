// ────────────────────────────────────────────────────────────────
// FavoriteCoursesRepository
// Dummy Favorite Courses data, taken from the Figma design. Swapping in a real
// API only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../home/models/home_course.dart';

class FavoriteCoursesRepository {
  const FavoriteCoursesRepository();

  // Figma's three cards: the Art & Design listing's courses, the middle one
  // already bought (play button and View Course instead of like and Enroll Now).
  List<HomeCourse> getCourses() => const [
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseIllustrations,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseFigma,
      title: 'Basic of Figma Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
      isEnrolled: true,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseLogo,
      title: 'Basic of Logo Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
  ];
}
