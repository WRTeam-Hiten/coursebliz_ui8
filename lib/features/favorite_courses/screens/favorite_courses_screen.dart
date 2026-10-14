// ────────────────────────────────────────────────────────────────
// FavoriteCoursesScreen
// What the "Favorites" row on the Profile tab opens: a pinned white top bar
// above a scrolling list of the courses hearted anywhere in the app (the list
// follows the hearts as they change), on the Primary/Fixed page background.
// With no favorite yet it says so, in the same illustration the empty Explore
// search uses.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../explore/widgets/explore_no_results.dart';
import '../../home/models/home_course.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_course_list.dart';
import '../controllers/favorites_controller.dart';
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
              Expanded(
                child: Obx(() {
                  final courses = _repository.getCourses(
                    FavoritesController.to.keys,
                  );

                  return courses.isEmpty
                      ? ExploreNoResults(
                          title: LabelKeys.favoriteCoursesEmptyTitle.tr,
                          message: LabelKeys.favoriteCoursesEmptyMessage.tr,
                        )
                      : _List(courses: courses);
                }),
              ),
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
