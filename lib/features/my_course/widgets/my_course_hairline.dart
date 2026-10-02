// ────────────────────────────────────────────────────────────────
// MyCourseHairline
// Figma's 0.5 divider lines are zero-height layers that sit on the middle of
// the gap between their neighbors, so this takes no layout height and just
// paints over it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class MyCourseHairline extends StatelessWidget {
  const MyCourseHairline({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 0,
      child: OverflowBox(
        maxHeight: ThemeConstants.hairlineThickness,
        child: Divider(
          height: ThemeConstants.hairlineThickness,
          thickness: ThemeConstants.hairlineThickness,
        ),
      ),
    );
  }
}
