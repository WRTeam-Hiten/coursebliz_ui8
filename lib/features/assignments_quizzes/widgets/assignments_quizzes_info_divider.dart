// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesInfoDivider
// The thin line between two facts on one row ("12 Points | Due Date - ...",
// "Pending | Due Date - ..."), stretching to the row's height.
// Figma's rotated divider takes no width: the 1px line sits on the middle of
// the 10 + 10 gap, like Hairline's zero-height line does.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class AssignmentsQuizzesInfoDivider extends StatelessWidget {
  const AssignmentsQuizzesInfoDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 0,
      child: OverflowBox(
        maxWidth: ThemeConstants.dividerThickness,
        child: VerticalDivider(
          width: ThemeConstants.dividerThickness,
          thickness: ThemeConstants.dividerThickness,
        ),
      ),
    );
  }
}
