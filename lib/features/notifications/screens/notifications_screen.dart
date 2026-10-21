// ────────────────────────────────────────────────────────────────
// NotificationsScreen
// What the "Notifications" row on the Profile tab opens.
// Layout: pinned white top bar → a lazy list of notification cards 12 apart,
// on the Primary/Fixed page background; an empty state when there are none.
// Local state: the loaded notifications, the error flag and the request id.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/notifications/models/notification_item.dart';
import 'package:foxora/features/notifications/repositories/data_repository.dart';
import 'package:foxora/features/notifications/widgets/notification_card.dart';
import 'package:get/get.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const NotificationsRepository _repository = NotificationsRepository();

  List<NotificationItem>? _notifications;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final notifications = await _repository.fetchNotifications();
      if (!mounted || requestId != _requestId) return;
      setState(() => _notifications = notifications);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.notificationsTitle.tr),
      body: AppLoadState<List<NotificationItem>>(
        data: _notifications,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (items) => items.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.notificationsEmptyTitle.tr,
          message: AppStrings.notificationsEmptyMessage.tr,
        ),
        builder: (context, items) => AppScrollBody.builder(
          itemCount: items.length,
          spacing: AppSpacing.s3,
          itemBuilder: (context, index) => NotificationCard(item: items[index]),
        ),
      ),
    );
  }
}
