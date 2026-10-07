// ────────────────────────────────────────────────────────────────
// NotificationIcon
// Figma's "Notification Icon": a 42 rounded tile on the low surface with the
// illustration centered on it. The illustration's frame is 44, so it overhangs
// the tile by 1 on each side, unclipped (the books, the pencil's book and the
// cap's ribbon show past the corners in the design).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../constants/notifications_constants.dart';
import '../models/notification_item.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({super.key, required this.item});

  final NotificationItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: NotificationsConstants.iconTileSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(
            NotificationsConstants.iconTileRadius,
          ),
        ),
        // The tile is tight, so the larger picture needs to be allowed past it
        // (and a smaller one, the gift, must not be stretched up to it).
        child: OverflowBox(
          minWidth: 0,
          minHeight: 0,
          maxWidth: NotificationsConstants.iconFrameSize,
          maxHeight: NotificationsConstants.iconFrameSize,
          child: Image.asset(
            item.iconAsset,
            width: item.iconSize,
            height: item.iconSize,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.medium,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}
