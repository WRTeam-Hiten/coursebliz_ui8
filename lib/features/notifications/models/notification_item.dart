import 'package:flutter/foundation.dart';

/// What a notification is about; picks the illustration on its card.
enum NotificationKind { streak, resources, assignment, lecture, discussion }

// One notification: what it is about, a title, when it arrived and a one- or
// two-line message.
@immutable
class NotificationItem {
  const NotificationItem({
    required this.kind,
    required this.title,
    required this.receivedAt,
    required this.message,
  });

  final NotificationKind kind;

  // Content from the backend, not translation keys.
  final String title;
  final String message;

  // When the notification arrived; the card shows it relative to now.
  final DateTime receivedAt;

  NotificationItem copyWith({
    NotificationKind? kind,
    String? title,
    DateTime? receivedAt,
    String? message,
  }) => NotificationItem(
    kind: kind ?? this.kind,
    title: title ?? this.title,
    receivedAt: receivedAt ?? this.receivedAt,
    message: message ?? this.message,
  );

  @override
  bool operator ==(Object other) =>
      other is NotificationItem &&
      other.kind == kind &&
      other.title == title &&
      other.receivedAt == receivedAt &&
      other.message == message;

  @override
  int get hashCode => Object.hash(kind, title, receivedAt, message);
}
