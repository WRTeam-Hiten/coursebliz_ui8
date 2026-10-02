// ────────────────────────────────────────────────────────────────
// CourseDetailsPill
// Figma's full-width pill button: 24 / 16 padding, bold 16 label, optionally
// outlined. Used by the Course Details bottom bar (Free Preview, Enroll Now)
// and the Ratings & Reviews "Submit".
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class CourseDetailsPill extends StatelessWidget {
  const CourseDetailsPill({
    super.key,
    required this.label,
    required this.color,
    required this.labelColor,
    this.borderColor,
  });

  final String label;
  final Color color;
  final Color labelColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
        border: borderColor == null ? null : Border.all(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing24,
          vertical: ThemeConstants.spacing16,
        ),
        // A label that does not fit (a narrow phone, a large text size)
        // scales down instead of being cut off.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: labelColor),
          ),
        ),
      ),
    );
  }
}
