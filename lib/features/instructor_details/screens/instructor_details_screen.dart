// ────────────────────────────────────────────────────────────────
// InstructorDetailsScreen
// What an instructor card on the All Instructors listing opens: the status-bar
// strip (which stays put), then a scrolling page of the instructor's preview
// image with the quick-info card and their course cards laid over its bottom
// edge, on the Primary/Fixed page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../all_instructors/models/all_instructor.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../constants/instructor_details_constants.dart';
import '../models/instructor_details.dart';
import '../repositories/data_repository.dart';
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
    final arguments = Get.arguments;
    final details = _repository.getInstructorDetails(
      arguments is AllInstructor ? arguments : null,
    );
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
class _InstructorDetailsBody extends StatelessWidget {
  const _InstructorDetailsBody({required this.details});

  final InstructorDetails details;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return LayoutBuilder(
      builder: (context, constraints) {
        final coverHeight =
            constraints.maxWidth / InstructorDetailsConstants.coverAspectRatio;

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
                      child: InstructorDetailsQuickInfo(details: details),
                    ),
                    FadeSlideIn(
                      child: HomeCourseList(courses: details.courses),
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
