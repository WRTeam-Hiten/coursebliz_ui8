import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_streak/models/streak_day.dart';
import 'package:foxora/features/my_streak/models/streak_goal.dart';
import 'package:foxora/features/my_streak/models/streak_reward.dart';

// Everything the My Streak screen shows: the running streak and its week, the
// goals and the rewards earned so far. The Goal Rewards card draws one of two
// designs from `hasRewards`: the earned rewards, or the "nothing yet" message.
@immutable
class MyStreak {
  const MyStreak({
    required this.days,
    required this.week,
    required this.goals,
    required this.rewards,
  });

  final int days;
  final List<StreakDay> week;
  final List<StreakGoal> goals;
  final List<StreakReward> rewards;

  bool get hasRewards => rewards.isNotEmpty;

  MyStreak copyWith({
    int? days,
    List<StreakDay>? week,
    List<StreakGoal>? goals,
    List<StreakReward>? rewards,
  }) => MyStreak(
    days: days ?? this.days,
    week: week ?? this.week,
    goals: goals ?? this.goals,
    rewards: rewards ?? this.rewards,
  );

  @override
  bool operator ==(Object other) =>
      other is MyStreak &&
      other.days == days &&
      listEquals(other.week, week) &&
      listEquals(other.goals, goals) &&
      listEquals(other.rewards, rewards);

  @override
  int get hashCode => Object.hash(
    days,
    Object.hashAll(week),
    Object.hashAll(goals),
    Object.hashAll(rewards),
  );
}
