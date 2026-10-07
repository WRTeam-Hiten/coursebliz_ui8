import 'streak_day.dart';
import 'streak_goal.dart';
import 'streak_reward.dart';

// Everything the My Streak screen shows: the running streak and its week, the
// goals and the rewards earned so far. The Goal Rewords card draws one of two
// designs from `hasRewards`: the earned reward, or the "nothing yet" message.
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
}
