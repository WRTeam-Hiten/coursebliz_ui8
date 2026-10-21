// ────────────────────────────────────────────────────────────────
// ForgotPasswordSheet
// Bottom sheet, drawn in the platform font: heading (title/subtitle + close)
// > email field > bottom action bar (Clear / Send Reset Link). Clear empties
// the field; Send Reset Link validates the email, then opens Reset Link Sent.
// A tap outside the field closes the keyboard.
// Local state: the form and the email controller.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_input_email_icon.dart';
import 'package:foxora/commons/widgets/app_platform_text_theme.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/commons/widgets/app_text_field.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/auth/widgets/auth_button.dart';
import 'package:foxora/features/auth/widgets/auth_form.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/validators.dart';
import 'package:get/get.dart';

class ForgotPasswordSheet extends StatefulWidget {
  const ForgotPasswordSheet({super.key});

  /// Opens the sheet; completes when it is closed.
  static Future<void> show() =>
      AppBottomSheet.show<void>(const ForgotPasswordSheet());

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(
    text: AppStrings.forgotPasswordEmailValue.tr,
  );

  // Off until the first send, so the field is not flagged while the user is
  // still typing.
  bool _showErrors = false;

  void _clear() {
    _emailController.clear();
    setState(() => _showErrors = false);
    _formKey.currentState?.reset();
  }

  void _send() {
    setState(() => _showErrors = true);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Get.back<void>();
    unawaited(Get.toNamed<void>(AppRoutes.resetLinkSent));
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPlatformTextTheme(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: context.hideKeyboard,
        child: SafeArea(
          top: false,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: context.colors.surfaceBright,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.xxl),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _Heading(),
                Padding(
                  padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
                  child: AuthForm(
                    formKey: _formKey,
                    showErrors: _showErrors,
                    child: AppTextField.sheet(
                      controller: _emailController,
                      prefixIcon: (color) => AppInputEmailIcon(color: color),
                      validator: Validators.email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.email],
                      onFieldSubmitted: (_) => _send(),
                    ),
                  ),
                ),
                AppSheetBottomAction(
                  child: Row(
                    spacing: AppSpacing.s3,
                    children: [
                      Expanded(
                        child: AuthButton.pill(
                          label: AppStrings.forgotPasswordClear.tr,
                          onPressed: _clear,
                        ),
                      ),
                      Expanded(
                        child: AuthButton.dark(
                          label: AppStrings.forgotPasswordApply.tr,
                          onPressed: _send,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// The title over its subtitle, 4 apart, and the close button 16 after them.
class _Heading extends StatelessWidget {
  const _Heading();

  // Figma's title tracking.
  static const double _titleLetterSpacing = 0.15;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s4,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s1,
              children: [
                Text(
                  AppStrings.forgotPasswordTitle.tr,
                  style: text.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    letterSpacing: _titleLetterSpacing,
                    color: colors.onSurface,
                  ),
                ),
                Text(
                  AppStrings.forgotPasswordSubtitle.tr,
                  style: text.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}
