// ────────────────────────────────────────────────────────────────
// InstructorDetailsStatusBar
// Figma's white "Status Bar" strip above the cover. It is only the space for
// the system status bar (Figma's own 9:41 clock and battery are the
// device's), and it stays put while the page scrolls under it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/screen_size.dart';
import '../../category_courses/constants/category_courses_constants.dart';

class InstructorDetailsStatusBar extends StatelessWidget {
  const InstructorDetailsStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: SizedBox(
        width: double.infinity,
        height: ScreenSize.topInset(
          context,
          CategoryCoursesConstants.statusBarMinHeight,
        ),
      ),
    );
  }
}
