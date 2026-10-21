import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_message.dart';

// The bubbles one person sent in a row, with the caption line under them.
@immutable
class MyCourseMessageGroup {
  const MyCourseMessageGroup({
    required this.messages,
    required this.sentAt,
    this.sender,
    this.isOwn = false,
  });

  final List<MyCourseMessage> messages;

  // When the group was sent; the caption shows its time of day.
  final DateTime sentAt;

  // Shown before the time; null for the user's own messages.
  final String? sender;

  // The user's own messages sit on the end side in a lighter bubble.
  final bool isOwn;

  MyCourseMessageGroup copyWith({
    List<MyCourseMessage>? messages,
    DateTime? sentAt,
    String? sender,
    bool? isOwn,
  }) => MyCourseMessageGroup(
    messages: messages ?? this.messages,
    sentAt: sentAt ?? this.sentAt,
    sender: sender ?? this.sender,
    isOwn: isOwn ?? this.isOwn,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseMessageGroup &&
      listEquals(other.messages, messages) &&
      other.sentAt == sentAt &&
      other.sender == sender &&
      other.isOwn == isOwn;

  @override
  int get hashCode =>
      Object.hash(Object.hashAll(messages), sentAt, sender, isOwn);
}
