import 'package:flutter/foundation.dart';

// One day in the week row: which weekday it is (DateTime.monday …
// DateTime.sunday) and whether the user kept the streak that day.
@immutable
class StreakDay {
  const StreakDay({required this.weekday, required this.isDone});

  final int weekday;
  final bool isDone;

  StreakDay copyWith({int? weekday, bool? isDone}) => StreakDay(
    weekday: weekday ?? this.weekday,
    isDone: isDone ?? this.isDone,
  );

  @override
  bool operator ==(Object other) =>
      other is StreakDay && other.weekday == weekday && other.isDone == isDone;

  @override
  int get hashCode => Object.hash(weekday, isDone);
}
