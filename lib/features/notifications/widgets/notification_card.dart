// ────────────────────────────────────────────────────────────────
// NotificationCard
// Figma's "Notification Card": a white 12-radius card holding the icon tile
// and, beside it, the title with its time and the message under them. There is
// nothing for a notification to open yet, so a tap only ripples.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../models/notification_item.dart';
import 'notification_icon.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.item});

  final NotificationItem item;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      radius: ThemeConstants.radius12,
      onTap: pressOnly,
      child: Row(
        spacing: ThemeConstants.spacing12,
        children: [
          NotificationIcon(item: item),
          Expanded(child: _Info(item: item)),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.item});

  final NotificationItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing6,
      children: [
        Row(
          crossAxisAlignment: item.centerTime
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          spacing: ThemeConstants.spacing10,
          children: [
            Expanded(
              child: Text(
                item.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            Text(item.time, softWrap: false, style: muted),
          ],
        ),
        Text(item.message, style: muted),
      ],
    );
  }
}
