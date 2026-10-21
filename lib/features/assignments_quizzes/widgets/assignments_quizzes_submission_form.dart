// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesSubmissionForm
// Figma's "Assignments", the body of the "My Submission" sheet: 16 padding,
// the assignment title field and the dashed upload box 12 apart, in a Form.
// It scrolls when a keyboard or a landscape phone leaves it too little room.
// The keyboard's Done closes the keyboard; the upload box has no file picker
// in this template, so it shows the demo notice.
// Local state: the form key and the title's controller.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_dashed_border.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_text_field.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/assignments_quizzes/constants/assignments_quizzes_constants.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class AssignmentsQuizzesSubmissionForm extends StatefulWidget {
  const AssignmentsQuizzesSubmissionForm({super.key});

  @override
  State<AssignmentsQuizzesSubmissionForm> createState() =>
      _AssignmentsQuizzesSubmissionFormState();
}

class _AssignmentsQuizzesSubmissionFormState
    extends State<AssignmentsQuizzesSubmissionForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _title = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            AppTextField(
              controller: _title,
              hint: AppStrings.assignmentsQuizzesSheetTitleHint.tr,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => context.hideKeyboard(),
            ),
            const _UploadBox(),
          ],
        ),
      ),
    );
  }
}

// Figma's dashed "Item": the upload arrow over "Upload Assignment", centered
// in a box at least 100 high.
class _UploadBox extends StatelessWidget {
  const _UploadBox();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppSpringPress(
      pressedScale: AppMotion.pressScaleWide,
      child: AppDashedBorder(
        color: context.appColors.outlineDim,
        fill: theme.colorScheme.surfaceContainerLow,
        radius: AppRadius.md,
        dash: AssignmentsQuizzesConstants.uploadBoxDash,
        // The ripple needs a Material of its own above the painted fill.
        child: Material(
          type: MaterialType.transparency,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: showDemoNotice,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: AssignmentsQuizzesConstants.uploadBoxMinHeight,
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: AppSpacing.s3,
                  children: [
                    const AppIcon(
                      AppAssets.assignmentsQuizzesUpload,
                      size: AppIconSize.s24,
                    ),
                    Text(
                      AppStrings.assignmentsQuizzesSheetUploadFile.tr,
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
