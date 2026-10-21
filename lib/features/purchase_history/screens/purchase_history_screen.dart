// ────────────────────────────────────────────────────────────────
// PurchaseHistoryScreen
// What the "Purchase History" row on the Profile tab opens.
// Layout: pinned white top bar → a lazy list of purchase cards 14 apart, on
// the Primary/Fixed page background; an empty state when nothing was bought.
// Local state: the loaded purchases, the error flag and the request id.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/features/purchase_history/models/purchase_item.dart';
import 'package:foxora/features/purchase_history/repositories/data_repository.dart';
import 'package:foxora/features/purchase_history/widgets/purchase_history_card.dart';
import 'package:get/get.dart';

class PurchaseHistoryScreen extends StatefulWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  static const PurchaseHistoryRepository _repository =
      PurchaseHistoryRepository();

  List<PurchaseItem>? _purchases;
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
      final purchases = await _repository.fetchPurchases();
      if (!mounted || requestId != _requestId) return;
      setState(() => _purchases = purchases);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.purchaseHistoryTitle.tr),
      body: AppLoadState<List<PurchaseItem>>(
        data: _purchases,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (items) => items.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.purchaseHistoryEmptyTitle.tr,
          message: AppStrings.purchaseHistoryEmptyMessage.tr,
        ),
        builder: (context, items) => AppScrollBody.builder(
          itemCount: items.length,
          itemBuilder: (context, index) =>
              PurchaseHistoryCard(item: items[index]),
        ),
      ),
    );
  }
}
