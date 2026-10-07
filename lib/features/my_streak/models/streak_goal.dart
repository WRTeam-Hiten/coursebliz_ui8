// One streak goal ("75 Day's") and how far the user is towards it. The goal
// list draws its dot, bar and connector from `progress` alone: a reached goal
// gets the flame and a full bar, one under way the active dot and a part-filled
// bar, one not started the idle dot and an empty bar.
class StreakGoal {
  const StreakGoal({
    required this.days,
    required this.progress,
    this.isHighlighted = false,
  });

  final int days;

  // 0 (not started) to 1 (reached).
  final double progress;

  // Figma tints the day pill of the goal the user has reached or is first in
  // line for, but leaves it plain on the second goal of the rewarded design
  // although that one is under way too, so the tint is data, not derived.
  final bool isHighlighted;

  bool get isReached => progress >= 1;
  bool get isStarted => progress > 0;
}
