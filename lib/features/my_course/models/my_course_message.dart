import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_message_part.dart';

// One chat bubble: its text, in the pieces that are drawn side by side.
@immutable
class MyCourseMessage {
  const MyCourseMessage({required this.parts});

  final List<MyCourseMessagePart> parts;

  MyCourseMessage copyWith({List<MyCourseMessagePart>? parts}) =>
      MyCourseMessage(parts: parts ?? this.parts);

  @override
  bool operator ==(Object other) =>
      other is MyCourseMessage && listEquals(other.parts, parts);

  @override
  int get hashCode => Object.hashAll(parts);
}
