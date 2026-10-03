import 'my_course_message_part.dart';

// One chat bubble: its text, in the pieces that are drawn side by side.
class MyCourseMessage {
  const MyCourseMessage({required this.parts});

  final List<MyCourseMessagePart> parts;
}
