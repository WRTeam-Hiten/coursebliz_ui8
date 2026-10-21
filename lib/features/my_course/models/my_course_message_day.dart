import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_message_group.dart';

// A day of the chat: its divider ("2 Days Ago", "Today") and the groups sent
// on it.
@immutable
class MyCourseMessageDay {
  const MyCourseMessageDay({required this.date, required this.groups});

  // The day the groups were sent (its time of day is not used).
  final DateTime date;
  final List<MyCourseMessageGroup> groups;

  MyCourseMessageDay copyWith({
    DateTime? date,
    List<MyCourseMessageGroup>? groups,
  }) => MyCourseMessageDay(
    date: date ?? this.date,
    groups: groups ?? this.groups,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseMessageDay &&
      other.date == date &&
      listEquals(other.groups, groups);

  @override
  int get hashCode => Object.hash(date, Object.hashAll(groups));
}
