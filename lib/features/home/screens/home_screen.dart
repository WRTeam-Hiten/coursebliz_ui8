// ────────────────────────────────────────────────────────────────
// HomeScreen
// A ListView of Home's sections — blue header/featured courses,
// category grid, running course, course list, top instructors, recommended
// courses and the footer — above the bottom navigation bar. ListView rather
// than SingleChildScrollView+Column so each new section is just one more list
// item, and offscreen sections are unmounted as the page grows instead of all
// staying resident.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../repositories/data_repository.dart';
import '../widgets/home_category_section.dart';
import '../widgets/home_course_list_section.dart';
import '../widgets/home_footer.dart';
import '../widgets/home_icon_drop.dart';
import '../widgets/home_instructor_section.dart';
import '../widgets/home_recommended_section.dart';
import '../widgets/home_running_course_section.dart';
import '../widgets/home_tab_scaffold.dart';
import '../widgets/home_top_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const HomeRepository _repository = HomeRepository();

  @override
  Widget build(BuildContext context) {
    // White status bar icons over the blue header.
    return HomeIconDropHost(
      child: FigmaTextTheme(
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
          ),
          child: HomeTabScaffold(
            selected: HomeNavTab.home,
            body: ListView(
              // ListView pads itself for MediaQuery's top inset by default (to
              // keep content clear of the status bar) — but HomeTopSection
              // already draws its blue background behind the status bar and
              // adds that same inset itself, so the default would double it.
              // No bottom padding either: the bottom bar takes the system
              // navigation inset, and the Scaffold removes it from the body.
              padding: EdgeInsets.zero,
              children: [
                HomeTopSection(
                  user: _repository.getUser(),
                  featuredCourses: _repository.getFeaturedCourses(),
                ),
                FadeSlideIn(
                  child: HomeCategorySection(
                    categories: _repository.getCategories(),
                  ),
                ),
                FadeSlideIn(
                  child: HomeRunningCourseSection(
                    course: _repository.getRunningCourse(),
                  ),
                ),
                FadeSlideIn(
                  child: HomeCourseListSection(
                    courses: _repository.getCourses(),
                  ),
                ),
                FadeSlideIn(
                  child: HomeInstructorSection(
                    instructors: _repository.getInstructors(),
                  ),
                ),
                FadeSlideIn(
                  child: HomeRecommendedSection(
                    courses: _repository.getRecommendedCourses(),
                  ),
                ),
                const FadeSlideIn(child: HomeFooter()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
