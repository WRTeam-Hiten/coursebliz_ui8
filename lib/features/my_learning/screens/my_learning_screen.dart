// ────────────────────────────────────────────────────────────────
// MyLearningScreen
// The My Learning tab ("My Courses"): a pinned white top section (title and
// the Running / Completed tabs) above the scrolling course cards, on the
// Primary/Fixed page background, with the bottom navigation bar below.
// Switching tabs cross-fades between the two lists; a finished course's "Claim
// Certificate" opens the certificate dialog.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../home/widgets/home_tab_scaffold.dart';
import '../models/my_learning_completed_course.dart';
import '../repositories/data_repository.dart';
import '../widgets/my_learning_certificate_dialog.dart';
import '../widgets/my_learning_completed_card.dart';
import '../widgets/my_learning_course_list.dart';
import '../widgets/my_learning_running_card.dart';
import '../widgets/my_learning_top_section.dart';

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

  // Rate Now and Edit Review both go to the reviews, whose rate card is where
  // a rating is given or changed.
  static void _openReviews() => Get.toNamed(AppRoutes.ratingsReviews);

  _MyLearningTab _tab = _MyLearningTab.running;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the white top section (light ones in dark
    // mode, where that section is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: HomeTabScaffold(
          selected: HomeNavTab.myLearning,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyLearningTopSection(
                title: LabelKeys.myLearningTitle.tr,
                tabLabels: [
                  LabelKeys.myLearningTabRunning.tr,
                  LabelKeys.myLearningTabCompleted.tr,
                ],
                selectedTab: _tab.index,
                onTabSelected: (index) =>
                    setState(() => _tab = _MyLearningTab.values[index]),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: ThemeConstants.selectionDuration,
                  layoutBuilder: _fillLayout,
                  child: _buildList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildList() {
    return switch (_tab) {
      _MyLearningTab.running => MyLearningCourseList(
        key: ValueKey(_tab),
        cards: [
          for (final course in _repository.getRunningCourses())
            MyLearningRunningCard(course: course),
        ],
      ),
      _MyLearningTab.completed => MyLearningCourseList(
        key: ValueKey(_tab),
        cards: [
          for (final course in _repository.getCompletedCourses())
            MyLearningCompletedCard(
              course: course,
              onActionTap: switch (course.action) {
                MyLearningCourseAction.claimCertificate =>
                  MyLearningCertificateDialog.show,
                MyLearningCourseAction.rateNow ||
                MyLearningCourseAction.editReview => _openReviews,
              },
            ),
        ],
      ),
    };
  }

  // Each list fills the area under the header (the default layout would let it
  // shrink to its content), while the outgoing one fades out beneath.
  static Widget _fillLayout(Widget? current, List<Widget> previous) {
    return Stack(fit: StackFit.expand, children: [...previous, ?current]);
  }
}
