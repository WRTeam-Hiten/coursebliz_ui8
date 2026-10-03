import 'my_course_message.dart';

// The bubbles one person sent in a row, with the line under them.
class MyCourseMessageGroup {
  const MyCourseMessageGroup({
    required this.messages,
    required this.time,
    this.sender,
    this.isOwn = false,
  });

  final List<MyCourseMessage> messages;
  final String time;

  // Shown before the time; null for the user's own messages.
  final String? sender;

  // The user's own messages sit on the end side in a lighter bubble.
  final bool isOwn;
}
