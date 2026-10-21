// ────────────────────────────────────────────────────────────────
// MyLearningRepository
// Demo My Learning data, laid out like the Figma design: the courses the
// learner is taking and has finished, and the networks a certificate can be
// shared on. Swapping in a real API only changes the method bodies.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/constants/course_ids.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_completed_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_content.dart';
import 'package:foxora/features/my_learning/models/my_learning_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_course_action.dart';
import 'package:foxora/features/my_learning/models/my_learning_running_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_share_target.dart';

class MyLearningRepository {
  const MyLearningRepository();

  /// Both tabs' courses and the certificate's share targets, each in display
  /// order. Throws when the data cannot be loaded.
  Future<MyLearningContent> fetchContent() async {
    final (_, catalogue) = await (
      Future<void>.delayed(AppDelays.network),
      _catalog.fetchCoursesByIds([
        for (final (course, _) in _runningCourses) ?course.courseId,
      ]),
    ).wait;
    final byId = {for (final course in catalogue) course.id: course};

    return MyLearningContent(
      runningCourses: [
        for (final (course, chapter) in _runningCourses)
          if (byId[course.courseId] case final catalogCourse?)
            MyLearningRunningCourse(
              course: course,
              chapter: chapter,
              catalogCourse: catalogCourse.copyWith(isEnrolled: true),
            ),
      ],
      completedCourses: _completedCourses,
      shareTargets: _shareTargets,
    );
  }

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  // The first one is the course Home shows as running, with the same progress.
  static const List<(MyLearningCourse, ChapterProgress)> _runningCourses = [
    (
      MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Basic of Illustrations Design | Crash-Course',
        completedChapters: 1,
        totalChapters: 4,
        hoursLeft: 17,
        courseId: CourseIds.basicIllustrationsDesign,
      ),
      ChapterProgress(
        title: 'Motion Effects',
        lectures: 6,
        assessments: 2,
        isActive: true,
      ),
    ),
    (
      MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Advance UX Design Crash Course | Figma',
        completedChapters: 2,
        totalChapters: 4,
        hoursLeft: 22,
        courseId: CourseIds.advanceUxDesign,
      ),
      ChapterProgress(
        title: 'User Behavior Science',
        lectures: 9,
        assessments: 3,
        isActive: true,
      ),
    ),
    (
      MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Product Design Basics | From Idea to Interface',
        completedChapters: 3,
        totalChapters: 5,
        hoursLeft: 9,
        courseId: CourseIds.productDesignBasics,
      ),
      ChapterProgress(
        title: 'Visual Design and Prototyping',
        lectures: 9,
        assessments: 3,
        isActive: true,
      ),
    ),
  ];

  // Finished courses, each offering a different next step.
  static const List<MyLearningCompletedCourse> _completedCourses = [
    MyLearningCompletedCourse(
      course: MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Basic Of Graphics and Assets Design',
        completedChapters: 3,
        totalChapters: 3,
        hoursLeft: 0,
      ),
      action: MyLearningCourseAction.claimCertificate,
      iconAsset: AppAssets.myLearningStar,
      iconLabel: AppStrings.myLearningRateCourse,
    ),
    MyLearningCompletedCourse(
      course: MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Advance Graphic Design Crash Course',
        completedChapters: 4,
        totalChapters: 4,
        hoursLeft: 0,
      ),
      action: MyLearningCourseAction.editReview,
      iconAsset: AppAssets.myCourseShare,
      iconLabel: AppStrings.commonShare,
    ),
    MyLearningCompletedCourse(
      course: MyLearningCourse(
        imageAsset: AppAssets.homeRunningCourse,
        title: 'Advance Marketing and Social Engagement Skills',
        completedChapters: 5,
        totalChapters: 5,
        hoursLeft: 0,
      ),
      action: MyLearningCourseAction.rateNow,
      iconAsset: AppAssets.myCourseShare,
      iconLabel: AppStrings.commonShare,
    ),
  ];

  static const List<MyLearningShareTarget> _shareTargets = [
    MyLearningShareTarget(
      name: 'Linkedin',
      iconAsset: AppAssets.myLearningLinkedin,
    ),
    MyLearningShareTarget(
      name: 'Instagram',
      iconAsset: AppAssets.myLearningInstagram,
    ),
  ];
}
