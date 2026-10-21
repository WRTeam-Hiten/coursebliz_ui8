// ────────────────────────────────────────────────────────────────
// AllCategoriesScreen
// What Home's "View All" under "Start your learning" opens: a pinned white
// top bar (Figma's 72 high) above a scrolling list of category cards, 12
// apart, on the Primary/Fixed page background.
// Local state: the loaded categories, the error flag and the id of the
// newest load.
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
import 'package:foxora/features/all_categories/models/all_category.dart';
import 'package:foxora/features/all_categories/repositories/data_repository.dart';
import 'package:foxora/features/all_categories/widgets/all_categories_item.dart';
import 'package:get/get.dart';

class AllCategoriesScreen extends StatefulWidget {
  const AllCategoriesScreen({super.key});

  @override
  State<AllCategoriesScreen> createState() => _AllCategoriesScreenState();
}

class _AllCategoriesScreenState extends State<AllCategoriesScreen> {
  static const AllCategoriesRepository _repository = AllCategoriesRepository();

  // Figma's app bar on this screen.
  static const double _appBarHeight = 72;

  List<AllCategory>? _categories;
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
      final categories = await _repository.fetchCategories();
      if (!mounted || requestId != _requestId) return;
      setState(() => _categories = categories);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(
        title: AppStrings.allCategoriesTitle.tr,
        height: _appBarHeight,
      ),
      body: AppLoadState<List<AllCategory>>(
        data: _categories,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (categories) => categories.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.allCategoriesEmptyTitle.tr,
          message: AppStrings.allCategoriesEmptyMessage.tr,
        ),
        builder: (context, categories) => AppScrollBody.builder(
          itemCount: categories.length,
          spacing: AppSpacing.s3,
          itemBuilder: (context, index) =>
              AllCategoriesItem(category: categories[index]),
        ),
      ),
    );
  }
}
