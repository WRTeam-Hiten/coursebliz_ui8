// ────────────────────────────────────────────────────────────────
// AppPages
// Every route of the app (AppRoutes) with the screen it builds and how it
// arrives: pages slide in from the end edge on SpringPageTransition, the home
// shell fades in like a tab, and onboarding fades in over the finished splash.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/routes/route_durations.dart';
import 'package:foxora/core/routes/spring_page_transition.dart';
import 'package:foxora/features/all_categories/screens/all_categories_screen.dart';
import 'package:foxora/features/all_instructors/screens/all_instructors_screen.dart';
import 'package:foxora/features/assignments_quizzes/screens/assignments_quizzes_screen.dart';
import 'package:foxora/features/auth/screens/create_account_screen.dart';
import 'package:foxora/features/auth/screens/login_screen.dart';
import 'package:foxora/features/auth/screens/reset_link_sent_screen.dart';
import 'package:foxora/features/category_courses/screens/category_courses_screen.dart';
import 'package:foxora/features/checkout/screens/checkout_screen.dart';
import 'package:foxora/features/course_details/screens/course_details_screen.dart';
import 'package:foxora/features/course_details/screens/course_info_screen.dart';
import 'package:foxora/features/favorite_courses/screens/favorite_courses_screen.dart';
import 'package:foxora/features/home/screens/home_shell_screen.dart';
import 'package:foxora/features/instructor_details/screens/instructor_details_screen.dart';
import 'package:foxora/features/my_course/screens/my_course_screen.dart';
import 'package:foxora/features/my_streak/screens/my_streak_screen.dart';
import 'package:foxora/features/my_streak/screens/streak_celebration_screen.dart';
import 'package:foxora/features/notifications/screens/notifications_screen.dart';
import 'package:foxora/features/onboarding/screens/onboarding_screen.dart';
import 'package:foxora/features/purchase_history/screens/purchase_history_screen.dart';
import 'package:foxora/features/ratings_reviews/screens/ratings_reviews_screen.dart';
import 'package:foxora/features/resources/screens/resources_screen.dart';
import 'package:foxora/features/splash/screens/splash_screen.dart';
import 'package:get/get.dart';

abstract final class AppPages {
  static final List<GetPage<dynamic>> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    // Fades in over the finished splash, which has opened into this screen's
    // own background, so the two meet without a seam.
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingScreen(),
      transition: Transition.fadeIn,
      transitionDuration: RouteDurations.splashHandoff,
    ),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(
      name: AppRoutes.createAccount,
      page: () => const CreateAccountScreen(),
    ),
    GetPage(
      name: AppRoutes.resetLinkSent,
      page: () => const ResetLinkSentScreen(),
    ),
    // The bottom-bar tabs (Home, Explore, My Learning, Profile) are tabs of
    // this one page, which fades in like a tab always has; the argument names
    // the tab it opens on.
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeShellScreen(),
      customTransition: SpringPageTransition.fade(),
      transitionDuration: SpringPageTransition.duration,
    ),
    // The slide follows the text direction, so it mirrors in RTL.
    GetPage(
      name: AppRoutes.categoryCourses,
      page: () => const CategoryCoursesScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.favoriteCourses,
      page: () => const FavoriteCoursesScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.purchaseHistory,
      page: () => const PurchaseHistoryScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.myStreak,
      page: () => const MyStreakScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.streakCelebration,
      page: () => const StreakCelebrationScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.allCategories,
      page: () => const AllCategoriesScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.allInstructors,
      page: () => const AllInstructorsScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.instructorDetails,
      page: () => const InstructorDetailsScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.myCourse,
      page: () => const MyCourseScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.courseDetails,
      page: () => const CourseDetailsScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.courseInfo,
      page: () => const CourseInfoScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.ratingsReviews,
      page: () => const RatingsReviewsScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.assignmentsQuizzes,
      page: () => const AssignmentsQuizzesScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
    GetPage(
      name: AppRoutes.resources,
      page: () => const ResourcesScreen(),
      customTransition: SpringPageTransition(),
      transitionDuration: SpringPageTransition.duration,
    ),
  ];
}
