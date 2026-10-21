// ────────────────────────────────────────────────────────────────
// AppInfoDivider
// The thin line between two facts on one row ("12 Points | Due Date - ...",
// "Pending | Due Date - ..."), stretching to the row's height.
// Figma's rotated divider takes no width: the 1px line sits on the middle of
// the 10 + 10 gap, like AppHairline's zero-height line does.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A 1px vertical rule that takes no layout width, as tall as its row.
class AppInfoDivider extends StatelessWidget {
  /// Draws the rule.
  const AppInfoDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 0,
      child: OverflowBox(
        maxWidth: AppStroke.thin,
        child: VerticalDivider(
          width: AppStroke.thin,
          thickness: AppStroke.thin,
        ),
      ),
    );
  }
}
