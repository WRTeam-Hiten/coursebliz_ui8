import 'my_course_message_group.dart';

// A day divider ("2 Days Ago") and the groups that follow it.
class MyCourseMessageDay {
  const MyCourseMessageDay({
    required this.label,
    required this.groups,
    this.isToday = false,
  });

  final String label;
  final List<MyCourseMessageGroup> groups;

  // Today's divider is drawn in the primary color.
  final bool isToday;
}
