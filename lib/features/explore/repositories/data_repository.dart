// ────────────────────────────────────────────────────────────────
// ExploreRepository
// Dummy Explore data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/course_ids.dart';
import '../../home/models/home_course.dart';

class ExploreRepository {
  const ExploreRepository();

  List<String> getFilters() => const [
    'Figma',
    'Adobe Express',
    'Canva',
    'Photoshop',
    'Illustration',
  ];

  List<HomeCourse> getRecommendedCourses() => const [
    HomeCourse(
      imageAsset: AssetsConstants.homeRecommended1,
      id: CourseIds.advanceUxDesign,
      title: 'Advance UX Design Crash Course | Figma',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeRecommended2,
      id: CourseIds.graphicsAssetsDesign,
      title: 'Basic Of Graphics and Assets Design',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeRecommended3,
      id: CourseIds.productDesignBasics,
      title: 'Product Design Basics',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeFeatured3,
      id: CourseIds.advanceGraphicDesign,
      title: 'Advance Graphic Design Crash Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
  ];

  String getCategoryTitle() => 'Art & Design';

  List<HomeCourse> getCategoryCourses() => const [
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
