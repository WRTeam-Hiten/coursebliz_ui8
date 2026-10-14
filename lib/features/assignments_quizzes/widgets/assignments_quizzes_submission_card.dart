// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesSubmissionCard
// Figma's "Task Info Container", under an open assignment: a low-surface card
// holding the resource file (icon, name, size, eye), the instructions and the
// "Upload Your Submission" button, 12 apart. The button opens the "My
// Submission" sheet; the file tile answers a tap with the press squeeze, as
// there is no file viewer to open yet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/assignments_quizzes_task.dart';
import 'assignments_quizzes_submission_sheet.dart';

class AssignmentsQuizzesSubmissionCard extends StatelessWidget {
  const AssignmentsQuizzesSubmissionCard({super.key, required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing16,
          vertical: ThemeConstants.spacing12,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            _FileTile(submission: submission),
            Text(
              submission.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
            _UploadButton(submission: submission),
          ],
        ),
      ),
    );
  }
}

// Figma's "Resources File Container". Its 1px outline is drawn inside the 12
// of padding, as Figma's stroke is, so the tile is 12 + 40 + 12 = 64 high.
class _FileTile extends StatelessWidget {
  const _FileTile({required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return PressArea(
      onTap: pressOnly,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          border: Border.all(color: context.appColorExtension.outlineDim),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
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
                      submission.fileName,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      submission.fileSize,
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
        ),
      ),
    );
  }
}

// Figma's "Submit Button": white with a 1px outline, drawn inside its padding
// like the file tile's. Opens the "My Submission" sheet.
class _UploadButton extends StatelessWidget {
  const _UploadButton({required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: SpringPress.builder(
        pressedScale: ThemeConstants.pressScaleWide,
        child: Material(
          type: MaterialType.transparency,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConstants.radius8),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => AssignmentsQuizzesSubmissionSheet.show(submission),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: ThemeConstants.spacing16,
                vertical: ThemeConstants.spacing12,
              ),
              child: Text(
                LabelKeys.assignmentsQuizzesUpload.tr,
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
            color: SpringPress.pressedFill(
              theme.colorScheme.surfaceContainerLowest,
              pressAmount,
            ),
            borderRadius: BorderRadius.circular(ThemeConstants.radius8),
            border: Border.all(color: context.appColorExtension.outlineDim),
          ),
          child: ink,
        ),
      ),
    );
  }
}
