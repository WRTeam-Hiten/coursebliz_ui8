// ────────────────────────────────────────────────────────────────
// InstructorDetailsScreen
// What an instructor card (All Instructors, Home, Course Details) opens: the status-bar
// strip (which stays put), then a scrolling page of the instructor's preview
// image with the quick-info card and their course cards laid over its bottom
// edge, on the Primary/Fixed page background. The quick-info card's Courses /
// About tabs swap the content under it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../all_instructors/models/all_instructor.dart';
import '../../home/models/home_instructor.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../constants/instructor_details_constants.dart';
import '../models/instructor_details.dart';
import '../models/instructor_details_tab.dart';
import '../repositories/data_repository.dart';
import '../widgets/instructor_details_about_tab.dart';
import '../widgets/instructor_details_cover.dart';
import '../widgets/instructor_details_quick_info.dart';
import '../widgets/instructor_details_status_bar.dart';

class InstructorDetailsScreen extends StatelessWidget {
  const InstructorDetailsScreen({super.key});

  static const InstructorDetailsRepository _repository =
      InstructorDetailsRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // The instructor card that was tapped; the default only covers opening
    // the route without one.
    // This screen's own route arguments: Get.arguments would be the top
    // route's while another screen or sheet covers this one.
    final arguments = ModalRoute.settingsOf(context)?.arguments;
    final details = switch (arguments) {
      HomeInstructor() => _repository.getInstructorDetailsFor(arguments),
      AllInstructor() => _repository.getInstructorDetails(arguments),
      _ => _repository.getInstructorDetails(null),
    };
    // Dark status bar icons over the white strip (light ones in dark mode,
    // where that strip is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const InstructorDetailsStatusBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: HomeContentWidth(
                    child: _InstructorDetailsBody(details: details),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// The cover with the cards laid over its bottom edge.
class _InstructorDetailsBody extends StatefulWidget {
  const _InstructorDetailsBody({required this.details});

  final InstructorDetails details;

  @override
  State<_InstructorDetailsBody> createState() => _InstructorDetailsBodyState();
}

class _InstructorDetailsBodyState extends State<_InstructorDetailsBody> {
  // The instructor's courses are what the screen opens on; About is one tap
  // away.
  InstructorDetailsTab _tab = InstructorDetailsTab.courses;

  @override
  Widget build(BuildContext context) {
    final details = widget.details;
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
                top: coverHeight - InstructorDetailsConstants.coverOverlap,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  start: ThemeConstants.spacing16,
                  top: ThemeConstants.spacing16,
                  end: ThemeConstants.spacing16,
                  bottom: ThemeConstants.spacing16 + bottomInset,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: ThemeConstants.spacing16,
                  children: [
                    FadeSlideIn(
                      child: InstructorDetailsQuickInfo(
                        details: details,
                        selectedTab: _tab,
                        onTabSelected: (tab) => setState(() => _tab = tab),
                      ),
                    ),
                    // Keyed by tab so each one fades in as it is opened.
                    FadeSlideIn(
                      key: ValueKey(_tab),
                      child: switch (_tab) {
                        InstructorDetailsTab.courses => HomeCourseList(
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
            ),
          ],
        );
      },
    );
  }
}
