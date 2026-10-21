// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesScreen
// What the assessment badge on My Course's playing lesson opens.
// Layout: pinned white top bar → one card per chapter (its assignments and
// quizzes), each rising in on its own, and the "Great Going Champ" footer, on
// the Primary/Fixed page background; an empty state when there are none.
// Local state: the loaded chapters, the error flag and the request id.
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
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_chapter.dart';
import 'package:foxora/features/assignments_quizzes/repositories/data_repository.dart';
import 'package:foxora/features/assignments_quizzes/widgets/assignments_quizzes_chapter_card.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesScreen extends StatefulWidget {
  const AssignmentsQuizzesScreen({super.key});

  @override
  State<AssignmentsQuizzesScreen> createState() =>
      _AssignmentsQuizzesScreenState();
}

class _AssignmentsQuizzesScreenState extends State<AssignmentsQuizzesScreen> {
  static const AssignmentsQuizzesRepository _repository =
      AssignmentsQuizzesRepository();

  List<AssignmentsQuizzesChapter>? _chapters;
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
      topBar: AppTopBar(title: AppStrings.assignmentsQuizzesTitle.tr),
      body: AppLoadState<List<AssignmentsQuizzesChapter>>(
        data: _chapters,
        hasError: _hasError,
        onRetry: _load,
        isEmpty: (chapters) => chapters.isEmpty,
        empty: AppEmptyState(
          title: AppStrings.assignmentsQuizzesEmptyTitle.tr,
          message: AppStrings.assignmentsQuizzesEmptyMessage.tr,
        ),
        builder: (context, chapters) => AppScrollBody.sections(
          footer: const _Footer(),
          children: [
            for (final chapter in chapters)
              AssignmentsQuizzesChapterCard(chapter: chapter),
          ],
        ),
      ),
    );
  }
}

// Figma's "Footer": the encouragement note, 16 above and below.
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s4),
      child: Text(
        AppStrings.assignmentsQuizzesFooter.tr,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
