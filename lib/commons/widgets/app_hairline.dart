// ────────────────────────────────────────────────────────────────
// AppHairline
// Figma's 0.5 divider lines are zero-height layers that sit on the middle of
// the gap between their neighbors, so this takes no layout height and just
// paints over it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A 0.5 horizontal rule that takes no layout height.
class AppHairline extends StatelessWidget {
  /// Draws the rule.
  const AppHairline({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 0,
      child: OverflowBox(
        maxHeight: AppStroke.hairline,
        child: Divider(
          height: AppStroke.hairline,
          thickness: AppStroke.hairline,
        ),
      ),
    );
  }
}
