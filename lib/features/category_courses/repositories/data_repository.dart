// ────────────────────────────────────────────────────────────────
// CategoryCoursesRepository
// Dummy category-listing data, taken from the Figma design. Swapping in a
// real API only changes this file — the methods keep returning the same
// models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/course_ids.dart';
import '../../home/models/home_course.dart';

class CategoryCoursesRepository {
  const CategoryCoursesRepository();

  String getTitle() => 'Art & Design';

  List<String> getFilters() => const [
    'Figma',
    'Adobe Express',
    'Canva',
    'Photoshop',
    'Illustration',
  ];

  List<HomeCourse> getCourses() => const [
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseIllustrations,
      id: CourseIds.basicIllustrationsDesign,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseFigma,
      id: CourseIds.basicFigmaDesign,
      title: 'Basic of Figma Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeCourseLogo,
      id: CourseIds.basicLogoDesign,
      title: 'Basic of Logo Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
  ];
}
