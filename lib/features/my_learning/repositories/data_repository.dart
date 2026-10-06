// ────────────────────────────────────────────────────────────────
// MyLearningRepository
// Dummy My Learning data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../home/models/home_running_course.dart';
import '../models/my_learning_completed_course.dart';
import '../models/my_learning_running_course.dart';
import '../models/my_learning_share_target.dart';

class MyLearningRepository {
  const MyLearningRepository();

  // Figma repeats one course three times.
  List<MyLearningRunningCourse> getRunningCourses() => const [
    _runningCourse,
    _runningCourse,
    _runningCourse,
  ];

  // Figma repeats one course three times, each offering a different next step.
  List<MyLearningCompletedCourse> getCompletedCourses() => const [
    MyLearningCompletedCourse(
      imageAsset: AssetsConstants.homeRunningCourse,
      title: _title,
      completedChapters: _completedChapters,
      totalChapters: _totalChapters,
      hoursLeft: _hoursLeft,
      action: MyLearningCourseAction.claimCertificate,
      iconAsset: AssetsConstants.myLearningStar,
    ),
    MyLearningCompletedCourse(
      imageAsset: AssetsConstants.homeRunningCourse,
      title: _title,
      completedChapters: _completedChapters,
      totalChapters: _totalChapters,
      hoursLeft: _hoursLeft,
      action: MyLearningCourseAction.editReview,
      iconAsset: AssetsConstants.myCourseShare,
    ),
    MyLearningCompletedCourse(
      imageAsset: AssetsConstants.homeRunningCourse,
      title: _title,
      completedChapters: _completedChapters,
      totalChapters: _totalChapters,
      hoursLeft: _hoursLeft,
      action: MyLearningCourseAction.rateNow,
      iconAsset: AssetsConstants.myCourseShare,
    ),
  ];

  List<MyLearningShareTarget> getShareTargets() => const [
    MyLearningShareTarget(
      name: 'Linkedin',
      iconAsset: AssetsConstants.myLearningLinkedin,
    ),
    MyLearningShareTarget(
      name: 'Instagram',
      iconAsset: AssetsConstants.myLearningInstagram,
    ),
  ];

  static const String _title = 'Basic of Illustrations Design | Crash-Course';
  static const int _completedChapters = 2;
  static const int _totalChapters = 4;
  static const int _hoursLeft = 21;

  static const MyLearningRunningCourse _runningCourse = MyLearningRunningCourse(
    imageAsset: AssetsConstants.homeRunningCourse,
    title: _title,
    completedChapters: _completedChapters,
    totalChapters: _totalChapters,
    hoursLeft: _hoursLeft,
    chapter: HomeChapter(
      title: 'Introduction to Haptics',
      lectures: 12,
      assessments: 3,
      isActive: true,
    ),
  );
}
