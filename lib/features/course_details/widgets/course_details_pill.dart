// ────────────────────────────────────────────────────────────────
// CourseDetailsPill
// Figma's full-width pill button: 24 / 16 padding, bold 16 label (optionally
// followed by an icon), optionally outlined. Used by the Course Details bottom bar (Free Preview, Enroll Now)
// and the Ratings & Reviews "Submit". Drawn static unless `onTap` is given.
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
    this.trailing,
    this.onTap,
  });

  final String label;
  final Color color;
  final Color labelColor;
  final Color? borderColor;

  // An icon 12 after the label (Figma's Download pill).
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;
    final trailing = this.trailing;
    final onTap = this.onTap;
    final text = Text(
      label,
      maxLines: 1,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(color: labelColor),
    );

    final content = Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: ThemeConstants.spacing24,
        vertical: ThemeConstants.spacing16,
      ),
      // A label that does not fit (a narrow phone, a large text size)
      // scales down instead of being cut off.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: trailing == null
            ? text
            : Row(
                mainAxisSize: MainAxisSize.min,
                spacing: ThemeConstants.spacing12,
                children: [text, trailing],
              ),
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
        border: borderColor == null ? null : Border.all(color: borderColor),
      ),
      // The ink sits inside the fill, so a tappable pill keeps the exact
      // geometry of a static one.
      child: onTap == null
          ? content
          : Material(
              type: MaterialType.transparency,
              shape: const StadiumBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}
