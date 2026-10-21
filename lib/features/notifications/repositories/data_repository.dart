// ────────────────────────────────────────────────────────────────
// NotificationsRepository
// Demo notifications, laid out like the Figma design, timed back from the
// moment they are fetched. Swapping in a real API only changes this file; the
// method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/notifications/models/notification_item.dart';

class NotificationsRepository {
  const NotificationsRepository();

  /// The user's notifications, newest first, after the network delay. An
  /// empty list means there are none. Throws when the server cannot be
  /// reached.
  Future<List<NotificationItem>> fetchNotifications() async {
    await Future<void>.delayed(AppDelays.network);
    final now = DateTime.now();

    return [
      NotificationItem(
        kind: NotificationKind.streak,
        title: 'Don’t miss today’s streak',
        receivedAt: now,
        message: 'Finish one lesson today to keep your streak',
      ),
      NotificationItem(
        kind: NotificationKind.resources,
        title: 'Lecture Resources added',
        receivedAt: now.subtract(const Duration(minutes: 8)),
        message: 'Two new files were added to Motion Effects',
      ),
      NotificationItem(
        kind: NotificationKind.assignment,
        title: 'Assignment Submission',
        receivedAt: now.subtract(const Duration(minutes: 46)),
        message: 'Make Addictive UI With Colors is due on 24 Oct.',
      ),
      NotificationItem(
        kind: NotificationKind.lecture,
        title: 'New Lecture Added',
        receivedAt: now.subtract(const Duration(hours: 3)),
        message: 'Advance Path Tracking is now live in your course.',
      ),
      NotificationItem(
        kind: NotificationKind.discussion,
        title: 'Message from Discussion',
        receivedAt: now.subtract(const Duration(hours: 26)),
        message: 'Mark (Instructor) posted a new message for @All.',
      ),
    ];
  }
}
