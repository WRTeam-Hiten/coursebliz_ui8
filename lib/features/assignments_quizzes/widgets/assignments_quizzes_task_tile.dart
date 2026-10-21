// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesTaskTile
// Figma's "Assignment Task": a low-surface icon box, the task's title over
// "<points> | Due Date - <date>", and a 24px trailing icon (a chevron for an
// assignment, play for a quiz). An open assignment shows its submission card
// 8 below the row; tapping an assignment's row opens or closes it, with the
// chevron turning over, and a quiz's row shows the demo notice.
// Local state: whether the submission card is open.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_info_divider.dart';
import 'package:foxora/commons/widgets/app_press_area.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/assignments_quizzes/constants/assignments_quizzes_constants.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_formatter.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_task.dart';
import 'package:foxora/features/assignments_quizzes/widgets/assignments_quizzes_submission_card.dart';
import 'package:foxora/utils/spring_curve.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesTaskTile extends StatefulWidget {
  const AssignmentsQuizzesTaskTile({required this.task, super.key});

  final AssignmentsQuizzesTask task;

  @override
  State<AssignmentsQuizzesTaskTile> createState() =>
      _AssignmentsQuizzesTaskTileState();
}

class _AssignmentsQuizzesTaskTileState
    extends State<AssignmentsQuizzesTaskTile> {
  late bool _isOpen = widget.task.isOpen;

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final submission = task.submission;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TaskRow(
          task: task,
          isOpen: _isOpen,
          onTap: submission == null
              ? showDemoNotice
              : () => setState(() => _isOpen = !_isOpen),
        ),
        // The card springs open and shut under the row; it is 8 below it.
        AnimatedSize(
          duration: SpringCurve.spatialDefault.duration,
          curve: SpringCurve.spatialDefault,
          alignment: AlignmentDirectional.topStart,
          child: submission != null && _isOpen
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: AppSpacing.s2,
                  ),
                  child: AssignmentsQuizzesSubmissionCard(
                    submission: submission,
                    dueDate: task.dueDate,
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.isOpen,
    required this.onTap,
  });

  final AssignmentsQuizzesTask task;
  final bool isOpen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppPressArea(
      onTap: onTap,
      child: _TaskRowContent(task: task, isOpen: isOpen),
    );
  }
}

class _TaskRowContent extends StatelessWidget {
  const _TaskRowContent({required this.task, required this.isOpen});

  final AssignmentsQuizzesTask task;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isQuiz = task.kind == AssignmentsQuizzesTaskKind.quiz;

    return Row(
      spacing: AppSpacing.s4,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
            // The assignment icon is the My Course "Note" icon (exported in the
            // brand's primary there), drawn in on-surface here.
            child: isQuiz
                ? const AppIcon(
                    AppAssets.assignmentsQuizzesQuiz,
                    size: AppIconSize.s24,
                  )
                : AppIcon(
                    AppAssets.myCourseNote,
                    size: AppIconSize.s24,
                    color: theme.colorScheme.onSurface,
                  ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s1,
            children: [
              Text(
                task.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              _Info(task: task),
            ],
          ),
        ),
        if (isQuiz)
          const AppIcon(
            AppAssets.allInstructorsPlay,
            size: AppIconSize.s24,
          )
        else
          AnimatedRotation(
            turns: isOpen
                ? AssignmentsQuizzesConstants.chevronExpandedQuarterTurns / 4
                : 0,
            duration: AppDurations.selection,
            // The 18-unit chevron from My Course, scaled up to 24: the same
            // shape and color, its stroke grows from 1.125 to Figma's 1.5.
            child: const AppIcon(
              AppAssets.myCourseChevronDown,
              size: AppIconSize.s24,
            ),
          ),
      ],
    );
  }
}

// "12 Points | Due Date - 12/02/2024": the divider stretches to the text's
// height. Figma keeps it on one line; on a narrow phone or with large text
// each half ends in an ellipsis rather than overflowing.
class _Info extends StatelessWidget {
  const _Info({required this.task});

  final AssignmentsQuizzesTask task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return IntrinsicHeight(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s2Half,
        children: [
          Flexible(
            child: Text(
              AppStrings.assignmentsQuizzesPoints.trParams({
                'count': '${task.points}',
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          const AppInfoDivider(),
          Flexible(
            child: Text(
              AppStrings.assignmentsQuizzesDueDate.trParams({
                'date': AssignmentsQuizzesFormatter.numericDate(task.dueDate),
              }),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
        ],
      ),
    );
  }
}
