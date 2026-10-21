// ────────────────────────────────────────────────────────────────
// ResourcesFileTile
// Figma's "Resource File Card": a white 40 square holding the file icon, the
// file's name over its size, and the eye, 10 apart. Tapping it squeezes it and
// shows the demo notice (the template has no file viewer). It answers taps
// across at least 44 high and reads as "Open <file>" to a screen reader.
// The icons are the Assignments & Quizzes file tile's (identical exports).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/resources/models/resources_file.dart';
import 'package:foxora/features/resources/models/resources_formatter.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class ResourcesFileTile extends StatelessWidget {
  const ResourcesFileTile({required this.file, super.key});

  final ResourcesFile file;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.resourcesOpenFile.trParams({'name': file.name}),
      excludeSemantics: true,
      child: AppTapTarget(
        child: AppPressArea(
          onTap: showDemoNotice,
          child: _Content(file: file),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.file});

  final ResourcesFile file;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: AppSpacing.s2Half,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(AppSpacing.s2),
            child: AppIcon(AppAssets.myCourseResources, size: AppIconSize.s24),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s1,
            children: [
              Text(
                file.name,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                ResourcesFormatter.fileSize(file.sizeBytes),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const AppIcon(AppAssets.assignmentsQuizzesView, size: AppIconSize.s24),
      ],
    );
  }
}
