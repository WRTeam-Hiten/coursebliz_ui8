// ────────────────────────────────────────────────────────────────
// NotificationCard
// Figma's "Notification Card": a white 12-radius card holding the icon tile
// and, beside it, the title with how long ago it arrived and the message under
// them. A notification has no page of its own in this template, so a tap shows
// the demo notice.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/notifications/models/notification_item.dart';
import 'package:foxora/features/notifications/models/notification_time_formatter.dart';
import 'package:foxora/features/notifications/widgets/notification_icon.dart';
import 'package:foxora/utils/tap_feedback.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({required this.item, super.key});

  final NotificationItem item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.md,
      onTap: showDemoNotice,
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          NotificationIcon(kind: item.kind),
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
    // Figma centers the time on the title's line in the discussion card and
    // tops it in the others.
    final isTimeCentered = item.kind == NotificationKind.discussion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s1Half,
      children: [
        Row(
          crossAxisAlignment: isTimeCentered
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          spacing: AppSpacing.s2Half,
          children: [
            Expanded(
              child: Text(
                item.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
            Text(
              NotificationTimeFormatter.relative(item.receivedAt),
              softWrap: false,
              style: muted,
            ),
          ],
        ),
        Text(item.message, style: muted),
      ],
    );
  }
}
