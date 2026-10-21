// ────────────────────────────────────────────────────────────────
// Asset paths
// Every bundled image/SVG path lives here so widgets never spell one out.
// ────────────────────────────────────────────────────────────────

class AppAssets {
  AppAssets._();

  static const String _images = 'assets/images';

  // ── Home: header ──
  static const String homeAvatar = '$_images/home_avatar.webp';
  static const String homeStreak = '$_images/home_streak.svg';

  // ── Home: featured + course cards ──
  static const String homeFeatured1 = '$_images/home_featured_1.webp';
  static const String homeFeatured2 = '$_images/home_featured_2.webp';
  static const String homeFeatured3 = '$_images/home_featured_3.webp';
  static const String homeCourseIllustrations =
      '$_images/home_course_illustrations.webp';
  static const String homeCourseFigma = '$_images/home_course_figma.webp';
  static const String homeCourseLogo = '$_images/home_course_logo.webp';
  static const String homeStar = '$_images/home_star.svg';
  static const String homeTimer = '$_images/home_timer.svg';
  static const String homeUsers = '$_images/home_users.svg';
  static const String homeHeart = '$_images/home_heart.svg';
  // The same heart filled in (a favorited course); not in Figma, which only
  // draws the outline.
  static const String homeHeartFilled = '$_images/home_heart_filled.svg';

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
  static const String homeRunningCourse = '$_images/home_running_course.webp';
  static const String homeBook = '$_images/home_book.svg';
  static const String homeSmallTimer = '$_images/home_small_timer.svg';
  static const String homeStatusActive = '$_images/home_status_active.svg';
  static const String homeStatusIdle = '$_images/home_status_idle.svg';
  static const String homeChapterPlay = '$_images/home_chapter_play.svg';
  static const String homeChapterLocked = '$_images/home_chapter_locked.svg';
  static const String homeStartLearningArrow =
      '$_images/home_start_learning_arrow.svg';

  // ── Home: instructors ──
  static const String homeInstructor1 = '$_images/home_instructor_1.webp';
  static const String homeInstructor2 = '$_images/home_instructor_2.webp';
  static const String homeInstructorCourses =
      '$_images/home_instructor_courses.svg';
  static const String homeInstructorStudents =
      '$_images/home_instructor_students.svg';

  // ── Home: recommended ──
  // Figma's fourth card reuses homeFeatured3 (byte-identical image).
  static const String homeRecommended1 = '$_images/home_recommended_1.webp';
  static const String homeRecommended2 = '$_images/home_recommended_2.webp';
  static const String homeRecommended3 = '$_images/home_recommended_3.webp';

  // ── Home: footer ──
  // The 24px logo is seven single-color pieces, placed by Figma's insets
  // (see home_footer_logo.dart).
  static const String homeFooterLogo1 = '$_images/home_footer_logo_1.svg';
  static const String homeFooterLogo2 = '$_images/home_footer_logo_2.svg';
  static const String homeFooterLogo3 = '$_images/home_footer_logo_3.svg';
  static const String homeFooterLogo4 = '$_images/home_footer_logo_4.svg';
  static const String homeFooterLogo5 = '$_images/home_footer_logo_5.svg';
  static const String homeFooterLogo6 = '$_images/home_footer_logo_6.svg';
  static const String homeFooterLogo7 = '$_images/home_footer_logo_7.svg';

  // ── Home: bottom navigation ──
  static const String homeNavHome = '$_images/home_nav_home.svg';
  static const String homeNavExplore = '$_images/home_nav_explore.svg';
  static const String homeNavMyLearning = '$_images/home_nav_my_learning.svg';
  static const String homeNavProfile = '$_images/home_nav_profile.svg';

  // ── Category courses ──
  // The 24px back arrow is two pieces (chevron + shaft), placed by Figma's
  // insets (see category_courses_back_arrow.dart).
  static const String categoryCoursesBackChevron =
      '$_images/category_courses_back_chevron.svg';
  static const String categoryCoursesBackShaft =
      '$_images/category_courses_back_shaft.svg';
  static const String categoryCoursesSearch =
      '$_images/category_courses_search.svg';
  static const String categoryCoursesFilter =
      '$_images/category_courses_filter.svg';

  // ── Explore ──
  // The "no results" illustration is Figma's "Image" node exported as one SVG,
  // with the Figma canvas it was exported inside (background and section
  // outline) removed; the artwork's own paths are untouched.
  static const String exploreNoResults = '$_images/explore_no_results.svg';

  // The filter sheet reuses the category-courses filter icon, Home's category
  // icons and the checkout radios (identical exports). Its 18px tick is its
  // own export, drawn dark; a ticked row tints it with the brand container.
  static const String exploreFilterCheck = '$_images/explore_filter_check.svg';

  // ── All instructors ──
  // The profile photos, the students / courses icons and the filter reuse the
  // Home instructor and category-courses exports (byte-identical); the back
  // arrow reuses the category-courses pieces. The play glyph is the black
  // twin of myCoursePlay, and the 18px star is its own export (Home's is 16).
  static const String allInstructorsPreview1 =
      '$_images/all_instructors_preview_1.webp';
  static const String allInstructorsPreview2 =
      '$_images/all_instructors_preview_2.webp';
  static const String allInstructorsPlay = '$_images/all_instructors_play.svg';
  static const String allInstructorsStar = '$_images/all_instructors_star.svg';

  // ── Instructor details ──
  // The About tab's 24px courses / students icons are their own exports
  // (Home's are 16 and blue); its tick, stars, arrow, reviewer photo and the
  // instructor photo reuse courseDetailsTick / courseDetailsRatingStar /
  // homeStar / allInstructorsStar / homeArrowRight / courseDetailsReviewer /
  // homeInstructor1 (identical exports).
  static const String instructorDetailsStatCourses =
      '$_images/instructor_details_stat_courses.svg';
  static const String instructorDetailsStatStudents =
      '$_images/instructor_details_stat_students.svg';

  // ── Checkout ──
  static const String checkoutEdit = '$_images/checkout_edit.svg';
  static const String checkoutReceipt = '$_images/checkout_receipt.svg';
  static const String checkoutRadio = '$_images/checkout_radio.svg';
  static const String checkoutRadioSelected =
      '$_images/checkout_radio_selected.svg';
  static const String checkoutSlideIndicator =
      '$_images/checkout_slide_indicator.svg';
  static const String checkoutGooglePay = '$_images/checkout_google_pay.webp';
  static const String checkoutPaytm = '$_images/checkout_paytm.webp';
  static const String checkoutPhonePe = '$_images/checkout_phone_pe.webp';

  // ── My Course ──
  // The timer beside each lesson, the chapter status dots and the chapter
  // play button reuse homeTimer / homeStatusActive / homeStatusIdle /
  // homeChapterPlay (byte-identical exports); the back arrow reuses the
  // category-courses pieces.
  static const String myCourseVideoPreview =
      '$_images/my_course_video_preview.webp';
  static const String myCourseFullscreen = '$_images/my_course_fullscreen.svg';
  static const String myCourseCaptions = '$_images/my_course_captions.svg';
  static const String myCourseSettings = '$_images/my_course_settings.svg';
  static const String myCoursePlay = '$_images/my_course_play.svg';
  static const String myCourseLike = '$_images/my_course_like.svg';
  static const String myCourseShare = '$_images/my_course_share.svg';
  static const String myCourseNote = '$_images/my_course_note.svg';
  // The badge only; its red dot is drawn in Flutter (my_course_now_playing).
  static const String myCourseAssessment = '$_images/my_course_assessment.svg';
  static const String myCoursePlayingTimer =
      '$_images/my_course_playing_timer.svg';
  // Points down; the expand button turns it half a turn to point up.
  static const String myCourseChevronDown =
      '$_images/my_course_chevron_down.svg';
  static const String myCourseSend = '$_images/my_course_send.svg';
  static const String myCourseCheckSmall = '$_images/my_course_check_small.svg';
  static const String myCourseCheck = '$_images/my_course_check.svg';
  static const String myCourseLock = '$_images/my_course_lock.svg';
  // The Course Info tab: its course card reuses homeCourseIllustrations /
  // homeTimer / homeUsers / allInstructorsStar (identical exports); the 16px
  // grey arrow and the four 24px action icons are their own exports.
  static const String myCourseArrowRight = '$_images/my_course_arrow_right.svg';
  static const String myCourseResources = '$_images/my_course_resources.svg';
  static const String myCourseCertificates =
      '$_images/my_course_certificates.svg';
  static const String myCourseShareCourse =
      '$_images/my_course_share_course.svg';
  static const String myCourseRate = '$_images/my_course_rate.svg';

  // ── Course Details ──
  // The cover is the course's own Home image; the 18px star, share, heart,
  // 16px book / timer, chapter dots, play / lock buttons and the arrow reuse
  // allInstructorsStar / myCourseShare / homeHeart / homeBook /
  // homeSmallTimer / homeStatusActive / homeStatusIdle / homeChapterPlay /
  // myCourseLock / homeArrowRight (identical exports); the back arrow reuses
  // the category-courses pieces. The 24px rating star is its own export
  // (Home's is 16).
  static const String courseDetailsStatChapters =
      '$_images/course_details_stat_chapters.svg';
  static const String courseDetailsStatMilestones =
      '$_images/course_details_stat_milestones.svg';
  static const String courseDetailsStatLectures =
      '$_images/course_details_stat_lectures.svg';
  static const String courseDetailsStatLevel =
      '$_images/course_details_stat_level.svg';
  static const String courseDetailsCertificate =
      '$_images/course_details_certificate.svg';
  static const String courseDetailsTick = '$_images/course_details_tick.svg';
  static const String courseDetailsRatingStar =
      '$_images/course_details_rating_star.svg';
  static const String courseDetailsReviewer =
      '$_images/course_details_reviewer.webp';

  // ── Ratings & Reviews ──
  // The instructor photo, the amber 24px / 16px stars and the back arrow
  // reuse the course's Home instructor image / courseDetailsRatingStar /
  // homeStar / the category-courses pieces (identical exports); the first
  // reviewer reuses courseDetailsReviewer. The grey star and the other two
  // reviewers are their own exports.
  static const String ratingsReviewsStarEmpty =
      '$_images/ratings_reviews_star_empty.svg';
  static const String ratingsReviewsReviewer2 =
      '$_images/ratings_reviews_reviewer_2.webp';
  static const String ratingsReviewsReviewer3 =
      '$_images/ratings_reviews_reviewer_3.webp';

  // ── Assignments & Quizzes ──
  // The quiz's play button reuses allInstructorsPlay, the file icon
  // myCourseResources and the back arrow the category-courses pieces
  // (identical exports). The assignment icon is myCourseNote (same shape,
  // exported in the brand's primary, so it is tinted) and the task chevron is
  // myCourseChevronDown scaled from 18 to 24 (same shape, color and, once
  // scaled, stroke); the "up" chevron is that one turned half a turn. The
  // chapter icon is one export drawn in primary for the current chapter and in
  // on-surface for the rest.
  static const String assignmentsQuizzesChapter =
      '$_images/assignments_quizzes_chapter.svg';
  static const String assignmentsQuizzesQuiz =
      '$_images/assignments_quizzes_quiz.svg';
  static const String assignmentsQuizzesView =
      '$_images/assignments_quizzes_view.svg';

  // The "My Submission" sheet: its 18px cross and the 24px upload arrow
  // (Figma's "Tick Icon") are new exports, neither is anywhere else yet.
  static const String assignmentsQuizzesClose =
      '$_images/assignments_quizzes_close.svg';
  static const String assignmentsQuizzesUpload =
      '$_images/assignments_quizzes_upload.svg';

  // ── My Learning ──
  // The course thumbnail, book / timer, status dot, play button and share
  // icon reuse homeRunningCourse / homeBook / homeSmallTimer /
  // homeStatusActive / homeChapterPlay / myCourseShare, and the sheet's
  // "I'll Do it later" arrow homeArrowRight (identical exports). The card's
  // 18px star is the outline of the star the reviews draw filled
  // (allInstructorsStar, ratingsReviewsStarEmpty), so it is its own export.
  // The certificate sheet's preview, download tray and the two share logos
  // are not anywhere else yet.
  static const String myLearningStar = '$_images/my_learning_star.svg';
  static const String myLearningCertificate =
      '$_images/my_learning_certificate.webp';
  static const String myLearningDownload = '$_images/my_learning_download.svg';
  static const String myLearningLinkedin = '$_images/my_learning_linkedin.svg';
  static const String myLearningInstagram =
      '$_images/my_learning_instagram.svg';

  // ── Profile ──
  // The menu's heart, file icons and the share button reuse homeHeart /
  // myCourseResources / myCourseShare (identical exports; the heart is the
  // 18px export, scaled). The photo is the same one as courseDetailsReviewer
  // but exported at 128px (that one is 66px, soft at Figma's 64).
  static const String profilePhoto = '$_images/profile_photo.webp';
  static const String profileEdit = '$_images/profile_edit.svg';
  static const String profileStreak = '$_images/profile_streak.svg';
  static const String profileGift = '$_images/profile_gift.svg';
  static const String profileBilling = '$_images/profile_billing.svg';
  static const String profileNotifications =
      '$_images/profile_notifications.svg';
  static const String profileLanguage = '$_images/profile_language.svg';
  static const String profileDarkMode = '$_images/profile_dark_mode.svg';
  static const String profileShield = '$_images/profile_shield.svg';
  static const String profileLogout = '$_images/profile_logout.svg';
  static const String profileDelete = '$_images/profile_delete.svg';
  // The Dark Mode switch's two states: off (grey track, hollow thumb) and on
  // (brand track, light thumb).

  // ── System language sheet ──
  // The two round flags, exported at 128px (a 24px icon stays sharp on a 3x
  // screen). Its radios are the checkout ones (identical exports). Urdu is
  // not in Figma's list: its flag is drawn here in the same flat style.
  static const String systemLanguageEnglish =
      '$_images/system_language_english.webp';
  static const String systemLanguageUrdu = '$_images/system_language_urdu.webp';

  // ── Notifications ──
  // The five raw Figma illustrations (the streak flame is 640px, the gift
  // 512px, the other three 128px), drawn 44 / 32 px in their tile.
  static const String notificationsStreak =
      '$_images/notifications_streak.webp';
  static const String notificationsGift = '$_images/notifications_gift.webp';
  static const String notificationsAssignment =
      '$_images/notifications_assignment.webp';
  static const String notificationsLecture =
      '$_images/notifications_lecture.webp';
  static const String notificationsDiscussion =
      '$_images/notifications_discussion.webp';

  // ── Logout ──
  // The pencil illustration (Figma's "Education Icons-38"), one SVG drawn with
  // AppIcon so its ink and blue follow the theme.
  static const String logoutIllustration = '$_images/logout_illustration.svg';

  // ── Purchase History ──
  // The copy icon beside a transaction id (violet stroke, mapped to the theme's
  // primary).
  static const String purchaseHistoryCopy =
      '$_images/purchase_history_copy.svg';

  // ── My Streak ──
  // Only the check in each day's circle (one drawing, tinted per state) and the
  // discount badge on a reward are new. The rest reuses what is bundled: the
  // 100px flame is profileStreak, the 24px flame on a reached goal is
  // homeStreak (tinted), the goal dots are homeStatusActive / homeStatusIdle,
  // the gift is profileGift, the course photo is homeCourseIllustrations, and
  // the empty-state illustration is exploreNoResults with its yellow accent
  // swapped for this frame's amber.
  static const String myStreakCheck = '$_images/my_streak_check.svg';
  static const String myStreakDiscount = '$_images/my_streak_discount.svg';

  // ── Onboarding ──
  static const String onboarding1 = '$_images/onboarding_1.svg';
  static const String onboarding2 = '$_images/onboarding_2.svg';
  static const String onboarding3 = '$_images/onboarding_3.svg';

  // ── Login, Create Account, Reset Link Sent ──
  static const String loginApple = '$_images/login_apple.svg';
  static const String loginGoogle = '$_images/login_google.svg';
  static const String resetLinkSent = '$_images/reset_link_sent.webp';

  // ── Auth logo and input field icons ──
  static const String loginLogo = '$_images/login_logo.svg';
  static const String inputUser = '$_images/input_user.svg';
  static const String inputLock = '$_images/input_lock.svg';
  static const String inputEyeSlash = '$_images/input_eye_slash.svg';
  static const String inputSmsBody = '$_images/input_sms_body.svg';
  static const String inputSmsFlap = '$_images/input_sms_flap.svg';
}
