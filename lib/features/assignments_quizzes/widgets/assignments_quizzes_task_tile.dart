// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesTaskTile
// Figma's "Assignment Task": a low-surface icon box, the task's title over
// "<points> | Due Date - <date>", and a 24px trailing icon (a chevron for an
// assignment, play for a quiz). An open assignment shows its submission card
// 8 below the row; tapping an assignment's row opens or closes it, with the
// chevron turning over, and a quiz's row only answers the tap.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/spring_curve.dart';
import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/info_divider.dart';
import '../../../commons/widgets/press_area.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/assignments_quizzes_constants.dart';
import '../models/assignments_quizzes_task.dart';
import 'assignments_quizzes_submission_card.dart';

class AssignmentsQuizzesTaskTile extends StatefulWidget {
  const AssignmentsQuizzesTaskTile({super.key, required this.task});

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
              ? pressOnly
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
                    top: ThemeConstants.spacing8,
                  ),
                  child: AssignmentsQuizzesSubmissionCard(
                    submission: submission,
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
    return PressArea(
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
          AnimatedRotation(
            turns: isOpen
                ? AssignmentsQuizzesConstants.chevronExpandedQuarterTurns / 4
                : 0,
            duration: ThemeConstants.selectionDuration,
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
            const InfoDivider(),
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
