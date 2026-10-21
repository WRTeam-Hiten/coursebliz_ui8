// ────────────────────────────────────────────────────────────────
// HomeData
// Home's demo data, taken from the Figma design: the learner, the category
// grid, the running course and the top instructors. The course cards come
// from the shared course catalogue instead (CourseCatalogRepository).
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/category_ids.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/models/home_user.dart';

abstract final class HomeData {
  static const HomeUser user = HomeUser(
    name: 'Noah Thompson',
    avatarAsset: AppAssets.homeAvatar,
    streakDays: 79,
  );

  static const List<HomeCategory> categories = [
    HomeCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'Language Learning',
      id: CategoryIds.languageLearning,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Programming & Coding',
      id: CategoryIds.programmingCoding,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'Art & Designing',
      id: CategoryIds.artDesign,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Artificial Intelligence',
      id: CategoryIds.artificialIntelligence,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Finance Accounting',
      id: CategoryIds.financeAccounting,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Business Management',
      id: CategoryIds.businessManagement,
    ),
    // Pages 2 and 3 of the grid — no Figma frame, so they reuse the six
    // icons above by topic.
    HomeCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Data Science',
      id: CategoryIds.dataScience,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Web & Mobile Apps',
      id: CategoryIds.webMobileApps,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'UI & UX Design',
      id: CategoryIds.uiUxDesign,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Digital Marketing',
      id: CategoryIds.digitalMarketing,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Stock Trading',
      id: CategoryIds.stockTrading,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'Spoken English',
      id: CategoryIds.spokenEnglish,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatAi,
      name: 'Machine Learning',
      id: CategoryIds.machineLearning,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatProgramming,
      name: 'Game Coding',
      id: CategoryIds.gameCoding,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatDesign,
      name: 'Photo & Video',
      id: CategoryIds.photoVideo,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatBusiness,
      name: 'Sales & Startups',
      id: CategoryIds.salesStartups,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatFinance,
      name: 'Personal Finance',
      id: CategoryIds.personalFinance,
    ),
    HomeCategory(
      iconAsset: AppAssets.homeCatLanguage,
      name: 'World Languages',
      id: CategoryIds.worldLanguages,
    ),
  ];

  // The course the learner is taking, with the same progress and chapters My
  // Learning and My Course show.
  static const RunningCourse runningCourse = RunningCourse(
    course: Course(
      imageAsset: AppAssets.homeRunningCourse,
      title: 'Basic of Illustrations Design | Crash-Course',
      rating: 4.5,
      durationDays: 18,
      students: 15630,
      price: 34.99,
      originalPrice: 59.99,
      isEnrolled: true,
    ),
    completedChapters: 1,
    totalChapters: 4,
    hoursLeft: 17,
    chapters: [
      ChapterProgress(
        title: 'Motion Effects',
        lectures: 6,
        assessments: 2,
        isActive: true,
      ),
      ChapterProgress(
        title: 'User Behavior Science',
        lectures: 9,
        assessments: 3,
        isActive: false,
      ),
    ],
  );

  // The same people (and numbers) as All Instructors and Course Details.
  static const List<Instructor> instructors = [
    Instructor(
      imageAsset: AppAssets.homeInstructor1,
      name: 'Mark Kevinson',
      role: 'Data Analytics and Cyber Security Head IBM and Google',
      rating: 4.7,
      courses: 18,
      students: 3240,
    ),
    Instructor(
      imageAsset: AppAssets.homeInstructor2,
      name: 'Dr. Smith Johnsen',
      role: 'Bio Tech & Mechanical Engineer | Oxford University',
      rating: 4.5,
      courses: 11,
      students: 1870,
    ),
    Instructor(
      imageAsset: AppAssets.homeInstructor2,
      name: 'Daniel Okafor',
      role: 'Senior Product Designer | Design Mentor at Adobe',
      rating: 4.8,
      courses: 7,
      students: 2615,
    ),
  ];
}
