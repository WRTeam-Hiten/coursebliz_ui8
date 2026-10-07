// ────────────────────────────────────────────────────────────────
// FavoriteCoursesScreen
// What the "Favorites" row on the Profile tab opens: a pinned white top bar
// above a scrolling list of the favorite course cards, on the Primary/Fixed
// page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../repositories/data_repository.dart';
import '../widgets/favorite_courses_top_section.dart';

class FavoriteCoursesScreen extends StatelessWidget {
  const FavoriteCoursesScreen({super.key});

  static const FavoriteCoursesRepository _repository =
      FavoriteCoursesRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the white top bar (light ones in dark mode,
    // where that bar is dark).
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
              const FavoriteCoursesTopSection(),
              Expanded(child: _List(courses: _repository.getCourses())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round around the cards.
class _List extends StatelessWidget {
  const _List({required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      child: FadeSlideIn(
        child: HomeContentWidth(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: ThemeConstants.spacing16,
              top: ThemeConstants.spacing16,
              end: ThemeConstants.spacing16,
              bottom: ThemeConstants.spacing16 + bottomInset,
            ),
            child: HomeCourseList(courses: courses),
          ),
        ),
      ),
    );
  }
}
