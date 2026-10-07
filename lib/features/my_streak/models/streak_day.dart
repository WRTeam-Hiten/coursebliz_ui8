// One day in the week row: its translation key ("Sun") and whether the user
// kept the streak that day.
class StreakDay {
  const StreakDay({required this.labelKey, required this.isDone});

  final String labelKey;
  final bool isDone;
}
