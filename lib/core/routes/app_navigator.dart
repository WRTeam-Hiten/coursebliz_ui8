// ────────────────────────────────────────────────────────────────
// AppNavigator
// Typed helpers for every screen and sheet one feature opens from another, so
// no feature imports another feature's screens or sheets and every caller
// passes the argument the destination reads. Screens are opened by route name
// (AppRoutes, AppPages); sheets through their own static show().
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/features/checkout/widgets/billing_details_sheet.dart';
import 'package:foxora/features/course_certificates/widgets/course_certificates_sheet.dart';
import 'package:foxora/features/explore_filter/widgets/explore_filter_sheet.dart';
import 'package:foxora/features/logout/widgets/logout_sheet.dart';
import 'package:foxora/features/system_language/widgets/system_language_sheet.dart';
import 'package:get/get.dart';

abstract final class AppNavigator {
  // ── Screens ──

  /// Replaces the whole stack with the home shell, open on [tab].
  static Future<void>? openHomeTab(HomeNavTab tab) =>
      Get.offAllNamed<void>(AppRoutes.home, arguments: tab);

  /// Opens Course Details for [course].
  static Future<void>? openCourseDetails(Course course) =>
      Get.toNamed<void>(AppRoutes.courseDetails, arguments: course);

  /// Opens Course Info for [details].
  static Future<void>? openCourseInfo(CourseDetails details) =>
      Get.toNamed<void>(AppRoutes.courseInfo, arguments: details);

  /// Opens Checkout to buy [course].
  static Future<void>? openCheckout(Course course) =>
      Get.toNamed<void>(AppRoutes.checkout, arguments: course);

  /// Opens My Course on [course]. With
  /// [replace] it takes the current screen's place (Checkout after paying).
  static Future<void>? openMyCourse({
    required Course course,
    bool replace = false,
  }) => replace
      ? Get.offNamed<void>(AppRoutes.myCourse, arguments: course)
      : Get.toNamed<void>(AppRoutes.myCourse, arguments: course);

  /// Opens the course listing of the category [categoryId] names.
  static Future<void>? openCategory(String categoryId) =>
      Get.toNamed<void>(AppRoutes.categoryCourses, arguments: categoryId);

  /// Opens the course listing screen on a ready-made [listing] (a section's
  /// "View All").
  static Future<void>? openCourseListing(CategoryListing listing) =>
      Get.toNamed<void>(AppRoutes.categoryCourses, arguments: listing);

  /// Opens Instructor Details for an instructor card on Home or Course
  /// Details.
  static Future<void>? openInstructor(Instructor instructor) =>
      Get.toNamed<void>(AppRoutes.instructorDetails, arguments: instructor);

  /// Opens Instructor Details for an All Instructors card.
  static Future<void>? openInstructorSummary(InstructorSummary instructor) =>
      Get.toNamed<void>(AppRoutes.instructorDetails, arguments: instructor);

  /// Opens Ratings & Reviews for a course's [details].
  static Future<void>? openCourseReviews(CourseDetails details) =>
      Get.toNamed<void>(AppRoutes.ratingsReviews, arguments: details);

  /// Opens Ratings & Reviews for an instructor's [details].
  static Future<void>? openInstructorReviews(InstructorDetails details) =>
      Get.toNamed<void>(AppRoutes.ratingsReviews, arguments: details);

  // ── Sheets ──

  /// Shows the Billing Details sheet; completes when it is closed.
  static Future<void> showBillingDetails() => BillingDetailsSheet.show();

  /// Shows the Logout confirmation sheet.
  static Future<void> showLogout() async => LogoutSheet.show();

  /// Shows the System Language sheet.
  static Future<void> showLanguage() async => SystemLanguageSheet.show();

  /// Shows the course's certificates sheet; completes when it is closed.
  static Future<void> showCertificates() => CourseCertificatesSheet.show();

  /// Shows the course filter sheet on [initial]; completes with the filter
  /// applied, or null when the sheet is closed without applying.
  static Future<CourseFilter?> showCourseFilter(CourseFilter initial) =>
      ExploreFilterSheet.show(initial: initial);
}
