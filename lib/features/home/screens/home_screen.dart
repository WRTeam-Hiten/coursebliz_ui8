// ────────────────────────────────────────────────────────────────
// HomeScreen
// A ListView of Home's sections — blue header/featured courses,
// category grid, running course, and (as they're built) the rest.
// ListView rather than SingleChildScrollView+Column so each new
// section is just one more list item, and offscreen sections are
// unmounted as the page grows instead of all staying resident.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/home_category_section.dart';
import '../widgets/home_course_list_section.dart';
import '../widgets/home_running_course_section.dart';
import '../widgets/home_style.dart';
import '../widgets/home_top_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    // White status bar icons over the blue header.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: colorScheme.primaryFixed,
        body: ListView(
          // ListView pads itself for MediaQuery's top inset by default (to
          // keep content clear of the status bar) — but HomeTopSection
          // already draws its blue background behind the status bar and
          // adds that same inset itself, so the default would double it.
          // Only the bottom inset is kept, so the last section scrolls
          // clear of the system navigation bar.
          padding: EdgeInsets.only(
            bottom: MediaQuery.paddingOf(context).bottom,
          ),
          children: const [
            HomeTopSection(),
            HomeCategorySection(),
            HomeRunningCourseSection(),
            HomeCourseListSection(),
          ],
        ),
      ),
    );
  }
}
