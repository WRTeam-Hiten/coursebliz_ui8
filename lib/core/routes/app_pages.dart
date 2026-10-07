import 'package:get/get.dart';

import '../../features/all_categories/screens/all_categories_screen.dart';
import '../../features/all_instructors/screens/all_instructors_screen.dart';
import '../../features/assignments_quizzes/screens/assignments_quizzes_screen.dart';
import '../../features/category_courses/screens/category_courses_screen.dart';
import '../../features/checkout/screens/checkout_screen.dart';
import '../../features/course_details/screens/course_details_screen.dart';
import '../../features/course_info/screens/course_info_screen.dart';
import '../../features/create_account/screens/create_account_screen.dart';
import '../../features/explore/screens/explore_screen.dart';
import '../../features/favorite_courses/screens/favorite_courses_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/instructor_details/screens/instructor_details_screen.dart';
import '../../features/login/screens/login_screen.dart';
import '../../features/login/screens/reset_link_sent_screen.dart';
import '../../features/my_course/screens/my_course_screen.dart';
import '../../features/my_learning/screens/my_learning_screen.dart';
import '../../features/my_streak/screens/my_streak_screen.dart';
import '../../features/my_streak/screens/streak_celebration_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/purchase_history/screens/purchase_history_screen.dart';
import '../../features/ratings_reviews/screens/ratings_reviews_screen.dart';
import '../../features/resources/screens/resources_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../constants/theme_constants.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(
      name: AppRoutes.createAccount,
      page: () => const CreateAccountScreen(),
    ),
    GetPage(
      name: AppRoutes.resetLinkSent,
      page: () => const ResetLinkSentScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    // Bottom-bar tabs, so they fade in like Home rather than sliding.
    GetPage(
      name: AppRoutes.explore,
      page: () => const ExploreScreen(),
      transition: Transition.fadeIn,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.myLearning,
      page: () => const MyLearningScreen(),
      transition: Transition.fadeIn,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
      transition: Transition.fadeIn,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    // Cupertino's slide follows the text direction, so it mirrors in RTL.
    GetPage(
      name: AppRoutes.categoryCourses,
      page: () => const CategoryCoursesScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.favoriteCourses,
      page: () => const FavoriteCoursesScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.purchaseHistory,
      page: () => const PurchaseHistoryScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.myStreak,
      page: () => const MyStreakScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.streakCelebration,
      page: () => const StreakCelebrationScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.allCategories,
      page: () => const AllCategoriesScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.allInstructors,
      page: () => const AllInstructorsScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.instructorDetails,
      page: () => const InstructorDetailsScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.myCourse,
      page: () => const MyCourseScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.courseDetails,
      page: () => const CourseDetailsScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.courseInfo,
      page: () => const CourseInfoScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.ratingsReviews,
      page: () => const RatingsReviewsScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.assignmentsQuizzes,
      page: () => const AssignmentsQuizzesScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
    GetPage(
      name: AppRoutes.resources,
      page: () => const ResourcesScreen(),
      transition: Transition.cupertino,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
  ];
}
