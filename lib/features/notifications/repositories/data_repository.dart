// ────────────────────────────────────────────────────────────────
// NotificationsRepository
// Dummy Notifications data, taken from the Figma design. Swapping in a real
// API only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../constants/notifications_constants.dart';
import '../models/notification_item.dart';

class NotificationsRepository {
  const NotificationsRepository();

  List<NotificationItem> getNotifications() => const [
    NotificationItem(
      iconAsset: AssetsConstants.notificationsStreak,
      title: 'Don’t miss today’s streak',
      time: 'Just Now',
      message: 'Today’s Learning class is due complete now',
    ),
    NotificationItem(
      iconAsset: AssetsConstants.notificationsGift,
      iconSize: NotificationsConstants.giftIconSize,
      title: 'Lecture Resources added',
      time: 'Just Now',
      message: 'Today’s Learning class is due complete now',
    ),
    NotificationItem(
      iconAsset: AssetsConstants.notificationsAssignment,
      title: 'Assignment Submission',
      time: '5 Min Ago',
      message: 'Server maintenance scheduled at midnight.',
    ),
    NotificationItem(
      iconAsset: AssetsConstants.notificationsLecture,
      title: 'New Lecture Added',
      time: '10 Min Ago',
      message: 'Quarterly review meeting starts in 30 minutes.',
    ),
    NotificationItem(
      iconAsset: AssetsConstants.notificationsDiscussion,
      title: 'Message from Discussion',
      time: '15 Min Ago',
      message: 'Please update your emergency contact information.',
      centerTime: true,
    ),
  ];
}
