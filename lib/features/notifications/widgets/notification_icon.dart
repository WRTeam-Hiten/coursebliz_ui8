// ────────────────────────────────────────────────────────────────
// NotificationIcon
// Figma's "Notification Icon": a 42 rounded tile on the low surface with the
// notification kind's illustration centered on it. The illustration's frame
// is 44, so it overhangs the tile by 1 on each side, unclipped (the books, the
// pencil's book and the cap's ribbon show past the corners in the design).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/features/notifications/models/notification_item.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({required this.kind, super.key});

  final NotificationKind kind;

  // A 42 square tile with Figma's 8.842 corner radius under a 44 frame.
  static const double _tileSize = 42;
  static const double _tileRadius = 8.842;
  static const double _frameSize = 44;

  // The gift is drawn at 72.73% of the frame (32), centered.
  static const double _giftSize = 32;

  @override
  Widget build(BuildContext context) {
    final (asset, size) = switch (kind) {
      NotificationKind.streak => (AppAssets.notificationsStreak, _frameSize),
      NotificationKind.resources => (AppAssets.notificationsGift, _giftSize),
      NotificationKind.assignment => (
        AppAssets.notificationsAssignment,
        _frameSize,
      ),
      NotificationKind.lecture => (AppAssets.notificationsLecture, _frameSize),
      NotificationKind.discussion => (
        AppAssets.notificationsDiscussion,
        _frameSize,
      ),
    };

    return SizedBox.square(
      dimension: _tileSize,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(_tileRadius),
        ),
        // The tile is tight, so the larger picture needs to be allowed past it
        // (and a smaller one, the gift, must not be stretched up to it).
        child: OverflowBox(
          minWidth: 0,
          minHeight: 0,
          maxWidth: _frameSize,
          maxHeight: _frameSize,
          child: AppImage(asset, width: size, height: size, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
