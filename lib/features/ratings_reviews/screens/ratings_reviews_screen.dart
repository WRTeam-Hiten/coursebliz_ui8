// ────────────────────────────────────────────────────────────────
// RatingsReviewsScreen
// What "View All Reviews" opens, on Course Details and on the Instructor
// Details About tab: a pinned white top bar above a scrolling page of the
// overall rating, every review and the "No More Reviews" footer, on the
// Primary/Fixed page background. An instructor's page also starts with the
// card for rating them.
//
// The route's argument is the CourseDetails or InstructorDetails whose
// reviews are loaded; any other argument shows the error state.
// Local state: the loaded reviews, the error flag and the id of the newest
// load.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/ratings_reviews/models/ratings_reviews_content.dart';
import 'package:foxora/features/ratings_reviews/repositories/data_repository.dart';
import 'package:foxora/features/ratings_reviews/widgets/ratings_reviews_list_card.dart';
import 'package:foxora/features/ratings_reviews/widgets/ratings_reviews_overall_card.dart';
import 'package:foxora/features/ratings_reviews/widgets/ratings_reviews_rate_card.dart';
import 'package:get/get.dart';

class RatingsReviewsScreen extends StatefulWidget {
  const RatingsReviewsScreen({super.key});

  @override
  State<RatingsReviewsScreen> createState() => _RatingsReviewsScreenState();
}

class _RatingsReviewsScreenState extends State<RatingsReviewsScreen> {
  static const RatingsReviewsRepository _repository =
      RatingsReviewsRepository();

  // This screen's own route arguments, read once: Get.arguments would be the
  // top route's while another screen or sheet covers this one.
  Object? _arguments;

  RatingsReviewsContent? _content;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_requestId > 0) return;
    _arguments = ModalRoute.settingsOf(context)?.arguments;
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    final Future<RatingsReviewsContent> request;
    switch (_arguments) {
      case final CourseDetails course:
        request = _repository.fetchCourseReviews(course);
      case final InstructorDetails instructor:
        request = _repository.fetchInstructorReviews(instructor);
      default:
        // Only reached on opening (there is no retry), before the first build.
        _hasError = true;
        return;
    }
    if (_hasError) setState(() => _hasError = false);
    try {
      final content = await request;
      if (!mounted || requestId != _requestId) return;
      setState(() => _content = content);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  bool get _hasValidArguments =>
      _arguments is CourseDetails || _arguments is InstructorDetails;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.ratingsReviewsTitle.tr),
      body: AppLoadState<RatingsReviewsContent>(
        data: _content,
        hasError: _hasError,
        onRetry: _hasValidArguments ? _load : null,
        builder: (context, content) {
          final instructor = content.instructor;
          // Figma's "Body": the cards and the footer 14 apart.
          return AppScrollBody.sections(
            footer: const _Footer(),
            children: [
              if (instructor != null)
                RatingsReviewsRateCard(instructor: instructor),
              RatingsReviewsOverallCard(content: content),
              RatingsReviewsListCard(reviews: content.reviews),
            ],
          );
        },
      ),
    );
  }
}

// Figma's "Footer": the end-of-list note, 16 above and below.
class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.s4),
      child: Text(
        AppStrings.ratingsReviewsNoMore.tr,
        textAlign: TextAlign.center,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
