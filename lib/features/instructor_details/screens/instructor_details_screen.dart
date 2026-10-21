// ────────────────────────────────────────────────────────────────
// InstructorDetailsScreen
// What an instructor card (All Instructors, Home, Course Details) opens: the
// status-bar strip (which stays put), then a scrolling page of the
// instructor's preview image with the quick-info card and their course cards
// laid over its bottom edge, on the Primary/Fixed page background. The
// quick-info card's Courses / About tabs swap the content under it.
//
// The card that was tapped (an Instructor or an InstructorSummary) is the
// route's argument and the profile is loaded for it; any other argument shows
// the error state, under a bare back button since the cover's is not there.
// Local state: the profile, the error flag, the id of the newest load and the
// open tab.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_course_grid.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/data/instructor_details_repository.dart';
import 'package:foxora/core/data/models/instructor.dart';
import 'package:foxora/core/data/models/instructor_details.dart';
import 'package:foxora/core/data/models/instructor_summary.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/instructor_details/constants/instructor_details_constants.dart';
import 'package:foxora/features/instructor_details/models/instructor_details_tab.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_about_tab.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_cover.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_quick_info.dart';
import 'package:foxora/features/instructor_details/widgets/instructor_details_status_bar.dart';
import 'package:foxora/utils/screen_size.dart';

class InstructorDetailsScreen extends StatefulWidget {
  const InstructorDetailsScreen({super.key});

  @override
  State<InstructorDetailsScreen> createState() =>
      _InstructorDetailsScreenState();
}

class _InstructorDetailsScreenState extends State<InstructorDetailsScreen> {
  static const InstructorDetailsRepository _repository =
      InstructorDetailsRepository();

  // This screen's own route arguments, read once: Get.arguments would be the
  // top route's while another screen or sheet covers this one.
  Object? _arguments;

  InstructorDetails? _details;
  bool _hasError = false;
  int _requestId = 0;

  // The instructor's courses are what the screen opens on; About is one tap
  // away.
  InstructorDetailsTab _tab = InstructorDetailsTab.courses;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_requestId > 0) return;
    _arguments = ModalRoute.settingsOf(context)?.arguments;
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    final Future<InstructorDetails> request;
    switch (_arguments) {
      case final Instructor instructor:
        request = _repository.fetchInstructorDetailsFor(instructor);
      case final InstructorSummary summary:
        request = _repository.fetchInstructorDetails(summary);
      default:
        // Only reached on opening (there is no retry), before the first build.
        _hasError = true;
        return;
    }
    if (_hasError) setState(() => _hasError = false);
    try {
      final details = await request;
      if (!mounted || requestId != _requestId) return;
      setState(() => _details = details);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  bool get _hasValidArguments =>
      _arguments is Instructor || _arguments is InstructorSummary;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      topBar: _hasError
          ? const AppTopBar.bare()
          : const InstructorDetailsStatusBar(),
      body: AppLoadState<InstructorDetails>(
        data: _details,
        hasError: _hasError,
        onRetry: _hasValidArguments ? _load : null,
        builder: (context, details) => SingleChildScrollView(
          child: AppContentWidth(
            child: _InstructorDetailsBody(
              details: details,
              tab: _tab,
              onTabSelected: (tab) => setState(() => _tab = tab),
            ),
          ),
        ),
      ),
    );
  }
}

// The cover with the cards laid over its bottom edge.
class _InstructorDetailsBody extends StatelessWidget {
  const _InstructorDetailsBody({
    required this.details,
    required this.tab,
    required this.onTabSelected,
  });

  final InstructorDetails details;
  final InstructorDetailsTab tab;
  final ValueChanged<InstructorDetailsTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        final coverHeight = ScreenSize.coverHeight(
          context,
          constraints.maxWidth / InstructorDetailsConstants.coverAspectRatio,
        );

        return Stack(
          children: [
            InstructorDetailsCover(
              imageAsset: details.coverAsset,
              height: coverHeight,
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: AppSpacing.s4,
                top:
                    coverHeight -
                    InstructorDetailsConstants.coverOverlap +
                    AppSpacing.s4,
                end: AppSpacing.s4,
                bottom: AppSpacing.s4 + bottomInset,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s4,
                children: [
                  AppFadeSlideIn(
                    child: InstructorDetailsQuickInfo(
                      details: details,
                      selectedTab: tab,
                      onTabSelected: onTabSelected,
                    ),
                  ),
                  // Keyed by tab so each one fades in as it is opened.
                  AppFadeSlideIn(
                    key: ValueKey(tab),
                    child: switch (tab) {
                      InstructorDetailsTab.courses => AppCourseGrid(
                        courses: details.courses,
                      ),
                      InstructorDetailsTab.about => InstructorDetailsAboutTab(
                        details: details,
                      ),
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
