// ────────────────────────────────────────────────────────────────
// MyStreakData
// The demo streak, in the two designs Figma draws: still on the first goal
// with nothing earned, and the first goal reached with its reward to claim.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/features/my_streak/models/my_streak.dart';
import 'package:foxora/features/my_streak/models/streak_day.dart';
import 'package:foxora/features/my_streak/models/streak_goal.dart';
import 'package:foxora/features/my_streak/models/streak_reward.dart';
import 'package:foxora/features/my_streak/models/streak_reward_details.dart';

abstract final class MyStreakData {
  // The week runs Sunday to Saturday and today is Monday: Sunday and today
  // are kept.
  static const List<StreakDay> _week = [
    StreakDay(weekday: DateTime.sunday, isDone: true),
    StreakDay(weekday: DateTime.monday, isDone: true),
    StreakDay(weekday: DateTime.tuesday, isDone: false),
    StreakDay(weekday: DateTime.wednesday, isDone: false),
    StreakDay(weekday: DateTime.thursday, isDone: false),
    StreakDay(weekday: DateTime.friday, isDone: false),
    StreakDay(weekday: DateTime.saturday, isDone: false),
  ];

  /// First design: a streak of 23 days (three full weeks plus Sunday and
  /// today), still on the first goal, nothing earned.
  static const MyStreak withoutReward = MyStreak(
    days: 23,
    week: _week,
    goals: [
      StreakGoal(days: 75, progress: 23 / 75, isHighlighted: true),
      StreakGoal(days: 180, progress: 0),
      StreakGoal(days: 365, progress: 0),
    ],
    rewards: [],
  );

  /// Second design: 79 days (eleven full weeks plus Sunday and today), the
  /// first goal reached, the second under way, and the rewards for the first
  /// waiting to be claimed. The first reward is Figma's; the bars under the
  /// card count three, so the other two are variants on catalogue courses.
  static const MyStreak withReward = MyStreak(
    days: 79,
    week: _week,
    goals: [
      StreakGoal(days: 75, progress: 1, isHighlighted: true),
      StreakGoal(days: 180, progress: 79 / 180),
      StreakGoal(days: 365, progress: 0),
    ],
    rewards: [
      StreakReward(
        imageAsset: AppAssets.homeCourseIllustrations,
        title: 'Basic of Illustrations Design | Crash-Course',
        discountPercent: 70,
        price: 17.99,
        originalPrice: 59.99,
        details: StreakRewardDetails(
          imageAsset: AppAssets.homeCourseIllustrations,
          title: 'Basic of Illustrations Design | Crash-Course',
          rating: 4.5,
          ratingsCount: 1800,
          price: 17.99,
          originalPrice: 59.99,
          discountPercent: 70,
        ),
      ),
      StreakReward(
        imageAsset: AppAssets.homeCourseFigma,
        title: 'Basic of Figma Design | Crash-Course',
        discountPercent: 50,
        price: 27.49,
        originalPrice: 54.99,
      ),
      StreakReward(
        imageAsset: AppAssets.homeCourseLogo,
        title: 'Basic of Logo Design | Crash-Course',
        discountPercent: 40,
        price: 23.99,
        originalPrice: 39.99,
      ),
    ],
  );
}
