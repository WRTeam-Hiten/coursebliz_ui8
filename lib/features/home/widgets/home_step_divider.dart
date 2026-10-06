// ────────────────────────────────────────────────────────────────
// HomeStepDivider
// Figma's vertical divider between two small stats on one line (chapters |
// hours left, lectures | assessments): 16 tall unless a design stretches it to
// its line of text.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';

class HomeStepDivider extends StatelessWidget {
  const HomeStepDivider({
    super.key,
    this.height = HomeConstants.stepDividerHeight,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: const VerticalDivider(
        width: ThemeConstants.dividerThickness,
        thickness: ThemeConstants.dividerThickness,
      ),
    );
  }
}
