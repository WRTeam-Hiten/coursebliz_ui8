// ────────────────────────────────────────────────────────────────
// MyLearningScreen
// The My Learning tab ("My Courses"): a pinned white top section (title and
// the Running / Completed tabs) above the selected tab's course cards, on the
// Primary/Fixed page background. HomeShellScreen puts it above the bottom
// navigation bar. Switching tabs cross-fades between the two lists; a tab
// with no courses shows its empty state. A finished course's "Claim
// Certificate" opens the certificate dialog, "Rate Now" and "Edit Review"
// open the course's reviews (whose rate card is where a rating is given or
// changed).
// Local state: the selected tab, the loaded content, whether loading failed,
// the id of the latest load, and whether a course's reviews are being opened.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_empty_state.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/course_catalog_repository.dart';
import 'package:foxora/core/data/course_details_repository.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/features/my_learning/models/my_learning_completed_course.dart';
import 'package:foxora/features/my_learning/models/my_learning_content.dart';
import 'package:foxora/features/my_learning/models/my_learning_course_action.dart';
import 'package:foxora/features/my_learning/repositories/data_repository.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_certificate_dialog.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_completed_card.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_course_list.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_running_card.dart';
import 'package:foxora/features/my_learning/widgets/my_learning_top_section.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

// The two tabs, in the order the strip shows them; also the key that lets the
// switcher cross-fade their lists.
enum _MyLearningTab { running, completed }

class MyLearningScreen extends StatefulWidget {
  const MyLearningScreen({super.key});

  @override
  State<MyLearningScreen> createState() => _MyLearningScreenState();
}

class _MyLearningScreenState extends State<MyLearningScreen> {
  static const MyLearningRepository _repository = MyLearningRepository();
  static const CourseCatalogRepository _catalog = CourseCatalogRepository();
  static const CourseDetailsRepository _details = CourseDetailsRepository();

  _MyLearningTab _tab = _MyLearningTab.running;
  MyLearningContent? _content;
  bool _hasError = false;
  int _requestId = 0;
  bool _isOpeningReviews = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final content = await _repository.fetchContent();
      if (!mounted || requestId != _requestId) return;
      setState(() => _content = content);
    } on Object catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  // Finds the catalogue course behind [completed] and opens its reviews.
  Future<void> _openReviews(MyLearningCompletedCourse completed) async {
    if (_isOpeningReviews) return;
    _isOpeningReviews = true;
    try {
      final matches = await _catalog.searchCourses(
        query: completed.course.title,
      );
      final details = await _details.fetchCourseDetails(matches.firstOrNull);
      if (!mounted) return;
      unawaited(AppNavigator.openCourseReviews(details));
    } on Object catch (_) {
      if (mounted) AppSnackbar.show(AppStrings.commonErrorMessage.tr);
    } finally {
      _isOpeningReviews = false;
    }
  }

  VoidCallback _actionFor(
    MyLearningContent content,
    MyLearningCompletedCourse course,
  ) => switch (course.action) {
    MyLearningCourseAction.claimCertificate => () => unawaited(
      MyLearningCertificateDialog.show(content.shareTargets),
    ),
    MyLearningCourseAction.rateNow ||
    MyLearningCourseAction.editReview => () => unawaited(_openReviews(course)),
  };

  @override
  Widget build(BuildContext context) {
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = context.isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MyLearningTopSection(
            title: AppStrings.myLearningTitle.tr,
            tabLabels: [
              AppStrings.myLearningTabRunning.tr,
              AppStrings.myLearningTabCompleted.tr,
            ],
            selectedTab: _tab.index,
            onTabSelected: (index) =>
                setState(() => _tab = _MyLearningTab.values[index]),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: AppDurations.selection,
              layoutBuilder: _fillLayout,
              child: KeyedSubtree(
                key: ValueKey(_tab),
                child: AppLoadState<MyLearningContent>(
                  data: _content,
                  hasError: _hasError,
                  onRetry: _load,
                  isEmpty: (content) => switch (_tab) {
                    _MyLearningTab.running => content.runningCourses.isEmpty,
                    _MyLearningTab.completed =>
                      content.completedCourses.isEmpty,
                  },
                  empty: switch (_tab) {
                    _MyLearningTab.running => AppEmptyState(
                      title: AppStrings.myLearningRunningEmptyTitle.tr,
                      message: AppStrings.myLearningRunningEmptyMessage.tr,
                    ),
                    _MyLearningTab.completed => AppEmptyState(
                      title: AppStrings.myLearningCompletedEmptyTitle.tr,
                      message: AppStrings.myLearningCompletedEmptyMessage.tr,
                    ),
                  },
                  builder: (context, content) => switch (_tab) {
                    _MyLearningTab.running => MyLearningCourseList(
                      itemCount: content.runningCourses.length,
                      itemBuilder: (context, index) => MyLearningRunningCard(
                        course: content.runningCourses[index],
                      ),
                    ),
                    _MyLearningTab.completed => MyLearningCourseList(
                      itemCount: content.completedCourses.length,
                      itemBuilder: (context, index) {
                        final course = content.completedCourses[index];
                        return MyLearningCompletedCard(
                          course: course,
                          onActionTap: _actionFor(content, course),
                        );
                      },
                    ),
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Each list fills the area under the header (the default layout would let it
  // shrink to its content), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(fit: StackFit.expand, children: [...previous, ?current]);
  }
}
