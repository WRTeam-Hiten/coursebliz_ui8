// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesSubmissionSheet
// Figma's "Chapter Details" bottom sheet, opened by the "Upload Your
// Submission" button.
// Layout: heading (title, "Pending | Due Date - …" and a close button) →
// the submission form (title field and dashed upload box) → the disabled
// "Submit" pill on its own bar at the foot. The sheet is Figma's 520 high
// plus the system navigation inset, and never taller than the screen leaves
// above the keyboard (a landscape phone, large text), where the form scrolls.
// A tap outside the title field closes the keyboard. Submit stays disabled
// (it takes no taps and reads as a disabled button): the template has no
// upload to send.
// The heading's status line is two-toned and its action bar has no shadow,
// so this does not use AppSheetFrame.
// Local state: none (the form keeps its own).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_info_divider.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/assignments_quizzes/models/assignments_quizzes_formatter.dart';
import 'package:foxora/features/assignments_quizzes/widgets/assignments_quizzes_submission_form.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesSubmissionSheet extends StatelessWidget {
  const AssignmentsQuizzesSubmissionSheet({required this.dueDate, super.key});

  // When the assignment is due, shown in the heading.
  final DateTime dueDate;

  /// Opens the sheet for an assignment due on [dueDate]; completes when it
  /// closes.
  static Future<void> show({required DateTime dueDate}) {
    return AppBottomSheet.show<void>(
      AssignmentsQuizzesSubmissionSheet(dueDate: dueDate),
    );
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboard = media.viewInsets.bottom;
    // The most the sheet may take: the screen below the status bar and above
    // the keyboard.
    final maxHeight = media.size.height - media.padding.top - keyboard;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: context.hideKeyboard,
      child: Padding(
        // Lifts the sheet clear of the keyboard while the title is typed.
        padding: EdgeInsetsDirectional.only(bottom: keyboard),
        child: AppContentWidth(
          shrinkWrapHeight: true,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: SizedBox(
              height: AppLayout.sheetHeight + media.padding.bottom,
              child: _Frame(dueDate: dueDate),
            ),
          ),
        ),
      ),
    );
  }
}

// The white sheet, 24 round at the top: heading, form and bottom bar.
class _Frame extends StatelessWidget {
  const _Frame({required this.dueDate});

  final DateTime dueDate;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceBright,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xxl),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Heading(dueDate: dueDate),
          const Expanded(child: AssignmentsQuizzesSubmissionForm()),
          const _BottomAction(),
        ],
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the info and the close button 10
// apart.
class _Heading extends StatelessWidget {
  const _Heading({required this.dueDate});

  final DateTime dueDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s1,
              children: [
                Text(
                  AppStrings.assignmentsQuizzesSheetTitle.tr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                _Status(dueDate: dueDate),
              ],
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}

// "Pending | Due Date - 24th October 2026": the divider stretches to the
// text's height.
class _Status extends StatelessWidget {
  const _Status({required this.dueDate});

  final DateTime dueDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.labelMedium;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s2Half,
        children: [
          Text(
            AppStrings.assignmentsQuizzesSheetStatusPending.tr,
            style: labelStyle?.copyWith(color: context.appColors.warning),
          ),
          const AppInfoDivider(),
          Expanded(
            child: Text(
              AppStrings.assignmentsQuizzesDueDate.trParams({
                'date': AssignmentsQuizzesFormatter.longDate(dueDate),
              }),
              style: labelStyle?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Figma's "Bottom Action": the "Submit" pill, grayed out as in Figma. It is
// disabled: it takes no taps and reads as a disabled button.
class _BottomAction extends StatelessWidget {
  const _BottomAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppSheetBottomAction(
      child: Semantics(
        button: true,
        enabled: false,
        child: AppPillButton(
          label: AppStrings.assignmentsQuizzesSheetSubmit.tr,
          color: colorScheme.surfaceDim,
          labelColor: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
