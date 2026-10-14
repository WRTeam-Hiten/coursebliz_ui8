// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesSubmissionSheet
// Figma's "Chapter Details" bottom sheet, opened by the "Upload Your
// Submission" button: a heading (title, "Pending | Due Date - ..." and a close
// button) over the assignment title field and the dashed upload box, and the
// disabled "Submit" pill on its own bar at the foot. The close button and
// Submit close it; the upload box has no file picker yet, so it only answers
// the tap.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../commons/widgets/dashed_border.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/info_divider.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/assignments_quizzes_constants.dart';
import '../models/assignments_quizzes_task.dart';

class AssignmentsQuizzesSubmissionSheet extends StatelessWidget {
  const AssignmentsQuizzesSubmissionSheet({
    super.key,
    required this.submission,
  });

  final AssignmentsQuizzesSubmission submission;

  static void show(AssignmentsQuizzesSubmission submission) {
    SpringBottomSheet.show(
      AssignmentsQuizzesSubmissionSheet(submission: submission),
    );
  }

  @override
  Widget build(BuildContext context) {
    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: Padding(
        // Lifts the sheet clear of the keyboard while the title is typed.
        padding: EdgeInsetsDirectional.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: HomeContentWidth(
          shrinkWrapHeight: true,
          child: _Frame(submission: submission),
        ),
      ),
    );
  }
}

// The white sheet, 24 round at the top. It is as high as Figma's frame, plus
// the system navigation inset, which the bottom bar's own background covers.
class _Frame extends StatelessWidget {
  const _Frame({required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SizedBox(
      height: AssignmentsQuizzesConstants.sheetHeight + bottomInset,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceBright,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(ThemeConstants.radius24),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Heading(submission: submission),
            const Expanded(child: _Body()),
            const _BottomAction(),
          ],
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the info and the close button 10
// apart.
class _Heading extends StatelessWidget {
  const _Heading({required this.submission});

  final AssignmentsQuizzesSubmission submission;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing10,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: ThemeConstants.spacing4,
              children: [
                Text(
                  LabelKeys.assignmentsQuizzesSheetTitle.tr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                _Status(dueDate: submission.dueDate),
              ],
            ),
          ),
          const SheetCloseButton(),
        ],
      ),
    );
  }
}

// "Pending | Due Date - 32st July 2024": the divider stretches to the text's
// height.
class _Status extends StatelessWidget {
  const _Status({required this.dueDate});

  final String dueDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle = theme.textTheme.labelMedium;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing10,
        children: [
          Text(
            LabelKeys.assignmentsQuizzesSheetStatusPending.tr,
            style: labelStyle?.copyWith(
              color: context.appColorExtension.warning,
            ),
          ),
          const InfoDivider(),
          Expanded(
            child: Text(
              LabelKeys.assignmentsQuizzesDueDate.trParams({'date': dueDate}),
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

// Figma's "Assignments": 16 padding, the title field and the upload box 12
// apart. It scrolls when a keyboard leaves it too little room.
class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [_TitleField(), _UploadBox()],
      ),
    );
  }
}

// Figma's single-line "Input Field": a bordered low-surface box, 48 high.
class _TitleField extends StatelessWidget {
  const _TitleField();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return SizedBox(
      height: AssignmentsQuizzesConstants.titleFieldHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          border: Border.all(color: context.appColorExtension.outlineDim),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing14,
            vertical: ThemeConstants.spacing12,
          ),
          // The field wraps its one line, centered in the box (a
          // textAlignVertical would move the typed text but not the hint).
          child: Center(
            child: TextField(
              textCapitalization: TextCapitalization.sentences,
              style: labelStyle?.copyWith(color: colorScheme.onSurface),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: LabelKeys.assignmentsQuizzesSheetTitleHint.tr,
                hintStyle: labelStyle?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's dashed "Item": the upload arrow over "Upload Assignment", centered
// in a 100 high box.
class _UploadBox extends StatelessWidget {
  const _UploadBox();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: AssignmentsQuizzesConstants.uploadBoxHeight,
      child: SpringPress(
        pressedScale: ThemeConstants.pressScaleWide,
        child: DashedBorder(
          color: context.appColorExtension.outlineDim,
          fill: theme.colorScheme.surfaceContainerLow,
          radius: ThemeConstants.radius12,
          dash: AssignmentsQuizzesConstants.uploadBoxDash,
          // The ripple needs a Material of its own above the painted fill.
          child: Material(
            type: MaterialType.transparency,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: pressOnly,
              child: Padding(
                padding: const EdgeInsetsDirectional.all(
                  ThemeConstants.spacing12,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: ThemeConstants.spacing12,
                  children: [
                    const HomeSvgIcon(
                      AssetsConstants.assignmentsQuizzesUpload,
                      size: ThemeConstants.iconSize24,
                    ),
                    Text(
                      LabelKeys.assignmentsQuizzesSheetUploadFile.tr,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Bottom Action": the "Submit" pill, grayed out as in Figma.
class _BottomAction extends StatelessWidget {
  const _BottomAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetBottomAction(
      child: CourseDetailsPill(
        label: LabelKeys.assignmentsQuizzesSheetSubmit.tr,
        color: colorScheme.surfaceDim,
        labelColor: colorScheme.onSurfaceVariant,
        onTap: Get.back,
      ),
    );
  }
}
