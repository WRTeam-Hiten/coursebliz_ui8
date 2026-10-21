// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesSubmissionCard
// Figma's "Task Info Container", under an open assignment: a low-surface card
// holding the resource file (icon, name, size, eye), the instructions and the
// "Upload Your Submission" button, 12 apart. The button opens the "My
// Submission" sheet; the file tile squeezes and shows the demo notice, as the
// template has no file viewer.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_formatter.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_submission.dart';
import 'package:foxora/features/assignments_quizzes/widgets/assignments_quizzes_submission_sheet.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesSubmissionCard extends StatelessWidget {
  const AssignmentsQuizzesSubmissionCard({
    required this.submission,
    required this.dueDate,
    super.key,
  });

  final AssignmentsQuizzesSubmission submission;

  // When the assignment is due, shown on the "My Submission" sheet.
  final DateTime dueDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s4,
          vertical: AppSpacing.s3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            _FileTile(submission: submission),
            Text(
              submission.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            _UploadButton(dueDate: dueDate),
          ],
        ),
      ),
    );
  }
}

// Figma's "Resources File Container". Its 1px outline is drawn inside the 12
// of padding, as Figma's stroke is, so the tile is 12 + 40 + 12 = 64 high. It
// reads as "Open <file>" to a screen reader.
class _FileTile extends StatelessWidget {
  const _FileTile({required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Semantics(
      button: true,
      label: AppStrings.assignmentsQuizzesOpenFile.trParams({
        'name': submission.fileName,
      }),
      excludeSemantics: true,
      child: AppPressArea(
        onTap: showDemoNotice,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: context.appColors.outlineDim),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
            child: Row(
              spacing: AppSpacing.s2Half,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Padding(
                    padding: EdgeInsetsDirectional.all(AppSpacing.s2),
                    child: AppIcon(
                      AppAssets.myCourseResources,
                      size: AppIconSize.s24,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.s1,
                    children: [
                      Text(
                        submission.fileName,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Text(
                        AssignmentsQuizzesFormatter.fileSize(
                          submission.fileSizeBytes,
                        ),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const AppIcon(
                  AppAssets.assignmentsQuizzesView,
                  size: AppIconSize.s24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Submit Button": white with a 1px outline, drawn inside its padding
// like the file tile's. Opens the "My Submission" sheet; it answers taps
// across at least 44 high.
class _UploadButton extends StatelessWidget {
  const _UploadButton({required this.dueDate});

  final DateTime dueDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: AppTapTarget(
        child: AppSpringPress.builder(
          pressedScale: AppMotion.pressScaleWide,
          child: Material(
            type: MaterialType.transparency,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => unawaited(
                AssignmentsQuizzesSubmissionSheet.show(dueDate: dueDate),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.s4,
                  vertical: AppSpacing.s3,
                ),
                child: Text(
                  AppStrings.assignmentsQuizzesUpload.tr,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
          builder: (context, pressAmount, ink) => DecoratedBox(
            decoration: BoxDecoration(
              color: AppSpringPress.pressedFill(
                theme.colorScheme.surfaceContainerLowest,
                pressAmount,
              ),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: context.appColors.outlineDim),
            ),
            child: ink,
          ),
        ),
      ),
    );
  }
}
