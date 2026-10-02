// ────────────────────────────────────────────────────────────────
// MyCourseTabs
// Figma's "Free Preview" tab strip: three equal tabs on a low-surface
// pill, the selected one filled with the inverse surface.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/my_course_constants.dart';

class MyCourseTabs extends StatelessWidget {
  const MyCourseTabs({super.key});

  static const List<String> _labels = [
    LabelKeys.myCourseTabProgress,
    LabelKeys.myCourseTabDiscussion,
    LabelKeys.myCourseTabCourseInfo,
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing4),
        child: Row(
          children: [
            for (final (index, label) in _labels.indexed)
              Expanded(
                child: _Tab(
                  label: label.tr,
                  isSelected: index == MyCourseConstants.selectedTabIndex,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.isSelected});

  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isSelected ? colorScheme.inverseSurface : null,
        borderRadius: BorderRadius.circular(
          isSelected ? ThemeConstants.radius12 : ThemeConstants.radius8,
        ),
      ),
      // Figma pads each tab 16 a side around a label that fills the rest, so
      // the label is centered in a third of the strip. Only a small gap is
      // kept here, and a label that still does not fit (a narrow phone, a
      // large text size) scales down instead of being cut off.
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing4,
          vertical: ThemeConstants.spacing12,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: theme.textTheme.labelLarge?.copyWith(
              color: isSelected
                  ? colorScheme.onInverseSurface
                  : colorScheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
