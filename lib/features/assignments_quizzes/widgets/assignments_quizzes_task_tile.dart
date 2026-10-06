// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesTaskTile
// Figma's "Assignment Task": a low-surface icon box, the task's title over
// "<points> | Due Date - <date>", and a 24px trailing icon (a chevron for an
// assignment, play for a quiz). An open assignment shows its submission card
// 8 below the row. Drawn static, as in Figma.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/assignments_quizzes_constants.dart';
import '../models/assignments_quizzes_task.dart';
import 'assignments_quizzes_submission_card.dart';

class AssignmentsQuizzesTaskTile extends StatelessWidget {
  const AssignmentsQuizzesTaskTile({super.key, required this.task});

  final AssignmentsQuizzesTask task;

  @override
  Widget build(BuildContext context) {
    final submission = task.submission;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing8,
      children: [
        _TaskRow(task: task),
        if (submission != null)
          AssignmentsQuizzesSubmissionCard(submission: submission),
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({required this.task});

  final AssignmentsQuizzesTask task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isQuiz = task.kind == AssignmentsQuizzesTaskKind.quiz;

    return Row(
      spacing: ThemeConstants.spacing16,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
            // The assignment icon is the My Course "Note" icon (exported in the
            // brand's primary there), drawn in on-surface here.
            child: isQuiz
                ? const HomeSvgIcon(
                    AssetsConstants.assignmentsQuizzesQuiz,
                    size: ThemeConstants.iconSize24,
                  )
                : HomeSvgIcon(
                    AssetsConstants.myCourseNote,
                    size: ThemeConstants.iconSize24,
                    color: theme.colorScheme.onSurface,
                  ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing4,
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
          const HomeSvgIcon(
            AssetsConstants.allInstructorsPlay,
            size: ThemeConstants.iconSize24,
          )
        else
          RotatedBox(
            quarterTurns: task.isExpanded
                ? AssignmentsQuizzesConstants.chevronExpandedQuarterTurns
                : 0,
            // The 18-unit chevron from My Course, scaled up to 24: the same
            // shape and color, its stroke grows from 1.125 to Figma's 1.5.
            child: const HomeSvgIcon(
              AssetsConstants.myCourseChevronDown,
              size: ThemeConstants.iconSize24,
            ),
          ),
      ],
    );
  }
}

// "12 Points | Due Date - 12/02/2024": the divider stretches to the text's
// height. Figma keeps it on one line; on a narrow phone or with large text the
// whole line shrinks to fit rather than wrapping the date or being cut.
class _Info extends StatelessWidget {
  const _Info({required this.task});

  final AssignmentsQuizzesTask task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing10,
          children: [
            Text(
              LabelKeys.assignmentsQuizzesPoints.trParams({
                'count': '${task.points}',
              }),
              style: style,
            ),
            const _InfoDivider(),
            Text(
              LabelKeys.assignmentsQuizzesDueDate.trParams({
                'date': task.dueDate,
              }),
              style: style,
            ),
          ],
        ),
      ),
    );
  }
}

// Figma's rotated divider takes no width: the 1px line sits on the middle of
// the 10 + 10 gap, like Hairline's zero-height line does.
class _InfoDivider extends StatelessWidget {
  const _InfoDivider();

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
