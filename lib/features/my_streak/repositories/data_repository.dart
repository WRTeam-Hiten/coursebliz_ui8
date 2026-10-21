// ────────────────────────────────────────────────────────────────
// MyStreakRepository
// The demo streak (MyStreakData); the reward courses are matched to Home's
// course list in the shared course catalogue (CourseCatalogRepository).
// Swapping in a real API only changes this file; the methods keep returning
// the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/models/category_listing.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/features/my_streak/models/my_streak.dart';
import 'package:foxora/features/my_streak/models/streak_reward.dart';
import 'package:foxora/features/my_streak/models/streak_reward_details.dart';
import 'package:foxora/features/my_streak/repositories/my_streak_data.dart';

class MyStreakRepository {
  const MyStreakRepository();

  static const CourseCatalogRepository _catalog = CourseCatalogRepository();

  // Which of the two demo designs fetchStreak returns: false the one with no
  // reward, true the one with rewards to claim.
  static const bool _hasReward = true;

  // What a reward course shows when the catalogue has no course of its
  // title.
  static const double _fallbackRating = 4.5;
  static const int _fallbackDurationDays = 14;
  static const int _fallbackStudents = 9800;

  /// The user's streak: its days, week, goals and earned rewards, after the
  /// network delay. Throws when the server cannot be reached.
  Future<MyStreak> fetchStreak() async {
    await Future<void>.delayed(AppDelays.network);
    return _hasReward ? MyStreakData.withReward : MyStreakData.withoutReward;
  }

  /// The catalogue course (Home's course list) a reward's sheet offers,
  /// matched by its cover, so "View Course" opens the full course. Falls back
  /// to a course built from the sheet's own details when the catalogue has
  /// no such course. Throws when the catalogue cannot be reached.
  Future<Course> fetchRewardCourse(StreakRewardDetails details) async {
    final courses = await _catalog.fetchHomeCourses();
    for (final course in courses) {
      if (course.imageAsset == details.imageAsset) return course;
    }
    return Course(
      imageAsset: details.imageAsset,
      title: details.title,
      rating: details.rating,
      durationDays: 0,
      students: 0,
      price: details.price,
      originalPrice: details.originalPrice,
    );
  }

  /// The [rewards] as the course listing "View All" opens, titled [title]. A
  /// reward carries only its image, title and prices, so the rating, days and
  /// students come from the catalogue course of the same title. Throws when
  /// the catalogue cannot be reached.
  Future<CategoryListing> fetchRewardsListing({
    required String title,
    required List<StreakReward> rewards,
  }) async {
    final catalog = await _catalog.fetchHomeCourses();

    return CategoryListing(
      title: title,
      filters: const [],
      courses: [
        for (final reward in rewards)
          _rewardCourse(
            reward,
            catalog.where((course) => course.title == reward.title).firstOrNull,
          ),
      ],
    );
  }

  Course _rewardCourse(StreakReward reward, Course? course) => Course(
    imageAsset: reward.imageAsset,
    title: reward.title,
    rating: course?.rating ?? _fallbackRating,
    durationDays: course?.durationDays ?? _fallbackDurationDays,
    students: course?.students ?? _fallbackStudents,
    price: reward.price,
    originalPrice: reward.originalPrice,
  );
}
