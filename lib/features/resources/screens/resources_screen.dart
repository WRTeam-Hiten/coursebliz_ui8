// ────────────────────────────────────────────────────────────────
// ResourcesScreen
// What the "Resources" row on My Course's Course Info tab opens.
// Layout: pinned white top bar → one card per chapter (its files), each
// rising in on its own, and the "Great Going Champ" footer, on the
// Primary/Fixed page background; an empty state when no chapter has files.
// Local state: the loaded chapters, the error flag and the request id.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_footer_note.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/features/resources/models/resources_chapter.dart';
import 'package:foxora/features/resources/repositories/data_repository.dart';
import 'package:foxora/features/resources/widgets/resources_chapter_card.dart';
import 'package:get/get.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  static const ResourcesRepository _repository = ResourcesRepository();

  List<ResourcesChapter>? _chapters;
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
      final chapters = await _repository.fetchChapters();
      if (!mounted || requestId != _requestId) return;
      setState(() => _chapters = chapters);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.resourcesTitle.tr),
      body: AppLoadState<List<ResourcesChapter>>(
        data: _chapters,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (chapters) => chapters.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.resourcesEmptyTitle.tr,
          message: AppStrings.resourcesEmptyMessage.tr,
        ),
        builder: (context, chapters) => AppScrollBody.sections(
          footer: AppFooterNote(label: AppStrings.resourcesFooter.tr),
          children: [
            for (final chapter in chapters)
              ResourcesChapterCard(chapter: chapter),
          ],
        ),
      ),
    );
  }
}
