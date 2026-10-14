// ────────────────────────────────────────────────────────────────
// MyStreakRepository
// Dummy My Streak data, taken from the two Figma designs. Swapping in a real
// API only changes this file — getStreak keeps returning the same model.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../category_courses/models/category_listing.dart';
import '../../home/models/home_course.dart';
import '../models/my_streak.dart';
import '../models/streak_day.dart';
import '../models/streak_goal.dart';
import '../models/streak_reward.dart';
import '../models/streak_reward_details.dart';

class MyStreakRepository {
  const MyStreakRepository();

  // Stands in for the backend until there is one: false returns the design
  // with no reward yet, true the one with a reward to claim.
  static const bool _hasReward = true;

  MyStreak getStreak() => _hasReward ? _withReward : _withoutReward;

  // The rewards as the course listing View All opens. Figma gives a reward
  // only its image, title and prices, so the rest of each card is the
  // listings' usual sample.
  CategoryListing getRewardsListing({
    required String title,
    required List<StreakReward> rewards,
  }) => CategoryListing(
    title: title,
    filters: const [],
    courses: [
      for (final reward in rewards)
        HomeCourse(
          imageAsset: reward.imageAsset,
          title: reward.title,
          rating: 4.5,
          durationDays: 12,
          students: 12300,
          price: reward.price,
          originalPrice: reward.originalPrice,
        ),
    ],
  );

  static const List<StreakDay> _week = [
    StreakDay(labelKey: LabelKeys.myStreakDaySun, isDone: true),
    StreakDay(labelKey: LabelKeys.myStreakDayMon, isDone: true),
    StreakDay(labelKey: LabelKeys.myStreakDayTue, isDone: false),
    StreakDay(labelKey: LabelKeys.myStreakDayWed, isDone: false),
    StreakDay(labelKey: LabelKeys.myStreakDayThu, isDone: false),
    StreakDay(labelKey: LabelKeys.myStreakDayFri, isDone: false),
    StreakDay(labelKey: LabelKeys.myStreakDaySat, isDone: false),
  ];

  // First design: still on the first goal, nothing earned.
  static const MyStreak _withoutReward = MyStreak(
    days: 23,
    week: _week,
    goals: [
      StreakGoal(days: 75, progress: 0.303, isHighlighted: true),
      StreakGoal(days: 180, progress: 0),
      StreakGoal(days: 365, progress: 0),
    ],
    rewards: [],
  );

  // Second design: the first goal reached, the second under way, and the
  // reward for the first waiting to be claimed. Its first reward is Figma's;
  // the dots under the card count three, so the other two are variants on
  // courses from the catalogue.
  static const MyStreak _withReward = MyStreak(
    days: 23,
    week: _week,
    goals: [
      StreakGoal(days: 75, progress: 1, isHighlighted: true),
      StreakGoal(days: 180, progress: 0.303),
      StreakGoal(days: 365, progress: 0),
    ],
    rewards: [
      StreakReward(
        imageAsset: AssetsConstants.homeCourseIllustrations,
        title: 'Basic of Illustrations Design | Crash-Course',
        discountPercent: 70,
        price: 5,
        originalPrice: 60.99,
        details: StreakRewardDetails(
          imageAsset: AssetsConstants.homeRecommended3,
          title:
              'Advance Figma UI/UX Course | Design Engineering and Psychology',
          rating: 4.5,
          ratingsCount: 1200,
          price: 39.99,
          originalPrice: 60.99,
          discountPercent: 70,
        ),
      ),
      StreakReward(
        imageAsset: AssetsConstants.homeCourseFigma,
        title: 'Basic of Figma Design | Crash-Course',
        discountPercent: 70,
        price: 5,
        originalPrice: 60.99,
      ),
      StreakReward(
        imageAsset: AssetsConstants.homeCourseLogo,
        title: 'Basic of Logo Design | Crash-Course',
        discountPercent: 70,
        price: 5,
        originalPrice: 60.99,
      ),
    ],
  );
}
