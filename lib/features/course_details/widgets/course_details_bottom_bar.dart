// ────────────────────────────────────────────────────────────────
// CourseDetailsBottomBar
// Figma's "Bottom Action": a white bar with a top outline and an upward
// shadow holding the Free Preview and Enroll Now pills.
//
// The bar adds the system navigation inset to its own bottom padding — a
// Scaffold strips that inset from the body once it has a bottom bar.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/course_details_constants.dart';

class CourseDetailsBottomBar extends StatelessWidget {
  const CourseDetailsBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: CourseDetailsConstants.shadowAlpha,
            ),
            offset: const Offset(0, -CourseDetailsConstants.shadowOffsetY),
            blurRadius: CourseDetailsConstants.shadowBlur,
          ),
        ],
      ),
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: Row(
            spacing: ThemeConstants.spacing12,
            children: [
              Expanded(
                child: _Pill(
                  label: LabelKeys.courseDetailsFreePreview.tr,
                  color: colorScheme.surfaceContainerLow,
                  labelColor: colorScheme.onSurface,
                  borderColor: colorScheme.surfaceDim,
                ),
              ),
              Expanded(
                child: _Pill(
                  label: LabelKeys.homeEnrollNow.tr,
                  color: colorScheme.inverseSurface,
                  labelColor: colorScheme.onInverseSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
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
