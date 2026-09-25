// ────────────────────────────────────────────────────────────────
// Asset paths
// Every bundled image/SVG path lives here so widgets never spell one out.
// ────────────────────────────────────────────────────────────────

class AssetsConstants {
  AssetsConstants._();

  static const String _images = 'assets/images';

  // ── Home: header ──
  static const String homeAvatar = '$_images/home_avatar.png';
  static const String homeStreak = '$_images/home_streak.svg';

  // ── Home: featured + course cards ──
  static const String homeFeatured1 = '$_images/home_featured_1.png';
  static const String homeFeatured2 = '$_images/home_featured_2.png';
  static const String homeFeatured3 = '$_images/home_featured_3.png';
  static const String homeCourseIllustrations =
      '$_images/home_course_illustrations.png';
  static const String homeCourseFigma = '$_images/home_course_figma.png';
  static const String homeCourseLogo = '$_images/home_course_logo.png';
  static const String homeStar = '$_images/home_star.svg';
  static const String homeTimer = '$_images/home_timer.svg';
  static const String homeUsers = '$_images/home_users.svg';
  static const String homeHeart = '$_images/home_heart.svg';

  // ── Home: shared arrows ──
  static const String homeArrowRight = '$_images/home_arrow_right.svg';
  static const String homeArrowRightDark = '$_images/home_arrow_right_dark.svg';

  // ── Home: categories ──
  static const String homeCatLanguage = '$_images/home_cat_language.svg';
  static const String homeCatProgramming = '$_images/home_cat_programming.svg';
  static const String homeCatDesign = '$_images/home_cat_design.svg';
  static const String homeCatAi = '$_images/home_cat_ai.svg';
  static const String homeCatFinance = '$_images/home_cat_finance.svg';
  static const String homeCatBusiness = '$_images/home_cat_business.svg';

  // ── Home: running course ──
  static const String homeRunningCourse = '$_images/home_running_course.png';
  static const String homeBook = '$_images/home_book.svg';
  static const String homeSmallTimer = '$_images/home_small_timer.svg';
  static const String homeStatusActive = '$_images/home_status_active.svg';
  static const String homeStatusIdle = '$_images/home_status_idle.svg';
  static const String homeChapterPlay = '$_images/home_chapter_play.svg';
  static const String homeChapterLocked = '$_images/home_chapter_locked.svg';
  static const String homeStartLearningArrow =
      '$_images/home_start_learning_arrow.svg';

  // ── Home: instructors ──
  static const String homeInstructor1 = '$_images/home_instructor_1.png';
  static const String homeInstructor2 = '$_images/home_instructor_2.png';
  static const String homeInstructorCourses =
      '$_images/home_instructor_courses.svg';
  static const String homeInstructorStudents =
      '$_images/home_instructor_students.svg';

  // ── Home: recommended ──
  // Figma's fourth card reuses homeFeatured3 (byte-identical image).
  static const String homeRecommended1 = '$_images/home_recommended_1.png';
  static const String homeRecommended2 = '$_images/home_recommended_2.png';
  static const String homeRecommended3 = '$_images/home_recommended_3.png';
}
