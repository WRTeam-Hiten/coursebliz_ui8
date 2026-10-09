// ────────────────────────────────────────────────────────────────
// HomeRepository
// Dummy Home data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/course_ids.dart';
import '../../../core/routes/app_routes.dart';
import '../models/home_category.dart';
import '../models/home_course.dart';
import '../models/home_instructor.dart';
import '../models/home_running_course.dart';
import '../models/home_user.dart';

class HomeRepository {
  const HomeRepository();

  HomeUser getUser() => const HomeUser(
    name: 'Jimmy Logen',
    avatarAsset: AssetsConstants.homeAvatar,
    streakDays: 23,
  );

  List<HomeCourse> getFeaturedCourses() => const [
    HomeCourse(
      imageAsset: AssetsConstants.homeFeatured1,
      title: 'Basic of Art Design | Beginner Friendly',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 49.99,
      originalPrice: 99.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeFeatured2,
      title: 'Advance Marketing and Social Engagement Skills',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
    HomeCourse(
      imageAsset: AssetsConstants.homeFeatured3,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
    ),
  ];

  List<HomeCategory> getCategories() => const [
    HomeCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'Language Learning',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Programing & Coding',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'Art & Designing',
      route: AppRoutes.categoryCourses,
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Artificial Intelligence',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Finance Accounting',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Business Management',
    ),
    // Pages 2 and 3 of the grid — no Figma frame, so they reuse the six
    // icons above by topic.
    HomeCategory(iconAsset: AssetsConstants.homeCatAi, name: 'Data Science'),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Web & Mobile Apps',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'UI & UX Design',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Digital Marketing',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Stock Trading',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'Spoken English',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatAi,
      name: 'Machine Learning',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatProgramming,
      name: 'Game Coding',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatDesign,
      name: 'Photo & Video',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatBusiness,
      name: 'Sales & Startups',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatFinance,
      name: 'Personal Finance',
    ),
    HomeCategory(
      iconAsset: AssetsConstants.homeCatLanguage,
      name: 'World Languages',
    ),
  ];

  HomeRunningCourse getRunningCourse() => const HomeRunningCourse(
    course: HomeCourse(
      imageAsset: AssetsConstants.homeRunningCourse,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 12,
      students: 12300,
      price: 39.99,
      originalPrice: 60.99,
      isEnrolled: true,
    ),
    completedChapters: 2,
    totalChapters: 4,
    hoursLeft: 21,
    chapters: [
      HomeChapter(
        title: 'Introduction to Haptics',
        lectures: 12,
        assessments: 3,
        isActive: true,
      ),
      HomeChapter(
        title: 'Motion Effects',
        lectures: 7,
        assessments: 3,
        isActive: false,
      ),
    ],
  );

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

  // The fourth card reuses the third featured course's image.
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

  // Figma's second and third cards carry the same instructor.
  List<HomeInstructor> getInstructors() => const [
    HomeInstructor(
      imageAsset: AssetsConstants.homeInstructor1,
      name: 'Mark Kevinson',
      role: 'Data Analytics and Cyber Security Head IBM and Google',
      rating: 4.5,
      courses: 18,
      students: 3000,
    ),
    HomeInstructor(
      imageAsset: AssetsConstants.homeInstructor2,
      name: 'Dr. Smith Johnsen',
      role: 'Bio Tech & Mechanical Engineer | Oxford University',
      rating: 4.5,
      courses: 18,
      students: 3000,
    ),
    HomeInstructor(
      imageAsset: AssetsConstants.homeInstructor2,
      name: 'Dr. Smith Johnsen',
      role: 'Bio Tech & Mechanical Engineer | Oxford University',
      rating: 4.5,
      courses: 18,
      students: 3000,
    ),
  ];
}
