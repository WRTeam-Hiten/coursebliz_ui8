// ────────────────────────────────────────────────────────────────
// MyCourseStatusBar
// Figma's bright-surface strip above the player. It is only the space for
// the system status bar (Figma's own 9:41 clock and battery are the
// device's), and it stays put while the page scrolls under it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/screen_size.dart';
import '../constants/my_course_constants.dart';

class MyCourseStatusBar extends StatelessWidget {
  const MyCourseStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceBright,
      child: SizedBox(
        width: double.infinity,
        height: ScreenSize.topInset(
          context,
          MyCourseConstants.statusBarMinHeight,
        ),
      ),
    );
  }
}
