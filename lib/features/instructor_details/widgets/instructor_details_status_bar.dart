// ────────────────────────────────────────────────────────────────
// InstructorDetailsStatusBar
// Figma's white "Status Bar" strip above the cover. It is only the space for
// the system status bar (Figma's own 9:41 clock and battery are the
// device's), and it stays put while the page scrolls under it. It is the
// lowest surface, as the white cards and top bars are.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/utils/screen_size.dart';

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
          AppLayout.statusBarMinHeight,
        ),
      ),
    );
  }
}
