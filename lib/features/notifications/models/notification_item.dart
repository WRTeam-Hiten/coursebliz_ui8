import '../constants/notifications_constants.dart';

// One notification: an illustration, a title with the time it arrived beside
// it, and a one- or two-line message under it.
class NotificationItem {
  const NotificationItem({
    required this.iconAsset,
    required this.title,
    required this.time,
    required this.message,
    this.iconSize = NotificationsConstants.iconFrameSize,
    this.centerTime = false,
  });

  final String iconAsset;

  // Content from the backend, not translation keys; `time` is the label the
  // server (or the repository) already formatted ("Just Now", "5 Min Ago").
  final String title;
  final String time;
  final String message;

  // How big the illustration is drawn inside its 44 frame.
  final double iconSize;

  // Figma centers the time on the title's line in the last card and tops it
  // in the others; kept as drawn.
  final bool centerTime;
}
