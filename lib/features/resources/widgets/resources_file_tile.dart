// ────────────────────────────────────────────────────────────────
// ResourcesFileTile
// Figma's "Resource File Card": a white 40 square holding the file icon, the
// file's name over its size, and the eye, 10 apart. Tapping it answers with the
// press squeeze; there is no file viewer to open yet.
// The icons are the Assignments & Quizzes file tile's (identical exports).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/resources_file.dart';

class ResourcesFileTile extends StatelessWidget {
  const ResourcesFileTile({super.key, required this.file});

  final ResourcesFile file;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressArea(
      onTap: pressOnly,
      child: Row(
        spacing: ThemeConstants.spacing10,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            ),
            child: const Padding(
              padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
              child: HomeSvgIcon(
                AssetsConstants.myCourseResources,
                size: ThemeConstants.iconSize24,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: ThemeConstants.spacing4,
              children: [
                Text(
                  file.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  file.size,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const HomeSvgIcon(
            AssetsConstants.assignmentsQuizzesView,
            size: ThemeConstants.iconSize24,
          ),
        ],
      ),
    );
  }
}
