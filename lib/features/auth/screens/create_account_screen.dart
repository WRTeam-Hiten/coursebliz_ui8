// ────────────────────────────────────────────────────────────────
// CreateAccountScreen
// Logo + brand name > white card (title, name/email/password/confirm form,
// Create Now, the login prompt) > terms & privacy note at the foot
// (AuthScaffold.note). The form is validated on Create Now (the two
// passwords must match), which stays outlined until every field holds text.
// Local state: the form and its four controllers.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/commons/widgets/app_input_email_icon.dart';
import 'package:foxora/commons/widgets/app_input_field_icon.dart';
import 'package:foxora/commons/widgets/app_text_field.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/features/auth/widgets/auth_button.dart';
import 'package:foxora/features/auth/widgets/auth_card.dart';
import 'package:foxora/features/auth/widgets/auth_form.dart';
import 'package:foxora/features/auth/widgets/auth_link_text.dart';
import 'package:foxora/features/auth/widgets/auth_scaffold.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:foxora/utils/validators.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(
    text: AppStrings.createAccountNameValue.tr,
  );
  final _emailController = TextEditingController(
    text: AppStrings.createAccountEmailValue.tr,
  );
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late final Listenable _fields = Listenable.merge([
    _nameController,
    _emailController,
    _passwordController,
    _confirmPasswordController,
  ]);

  // Off until the first submit, so the fields are not flagged while the user
  // is still filling them in.
  bool _showErrors = false;

  bool get _isFormFilled =>
      _nameController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty;

  // Demo sign-up: any valid details create the account.
  void _submit() {
    setState(() => _showErrors = true);
    if (_formKey.currentState?.validate() ?? false) {
      unawaited(Get.offAllNamed<void>(AppRoutes.home));
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold.note(
      card: AuthForm(
        formKey: _formKey,
        showErrors: _showErrors,
        child: AuthCard(
          title: AppStrings.createAccountTitle.tr,
          subtitle: AppStrings.createAccountSubtitle.tr,
          children: [
            AppTextField(
              controller: _nameController,
              prefixIcon: (color) => AppInputFieldIcon.user(color: color),
              validator: Validators.required,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
            ),
            const AppGap.s3(),
            AppTextField(
              controller: _emailController,
              prefixIcon: (color) => AppInputEmailIcon(color: color),
              validator: Validators.email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
            ),
            const AppGap.s3(),
            AppTextField(
              controller: _passwordController,
              hint: AppStrings.createAccountPasswordHint.tr,
              obscureText: true,
              prefixIcon: (color) => AppInputFieldIcon.lock(color: color),
              validator: Validators.password,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.newPassword],
            ),
            const AppGap.s3(),
            AppTextField(
              controller: _confirmPasswordController,
              hint: AppStrings.createAccountConfirmPasswordHint.tr,
              obscureText: true,
              prefixIcon: (color) => AppInputFieldIcon.lock(color: color),
              validator: (value) =>
                  Validators.confirmPassword(value, _passwordController.text),
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.newPassword],
              onFieldSubmitted: (_) => _submit(),
            ),
            const AppGap.s4(),
            // Outlined while a field is empty; dark once every one holds text.
            ListenableBuilder(
              listenable: _fields,
              builder: (context, _) => _isFormFilled
                  ? AuthButton.dark(
                      label: AppStrings.createAccountCreateNow.tr,
                      onPressed: _submit,
                      hasArrow: true,
                    )
                  : AuthButton.outlined(
                      label: AppStrings.createAccountCreateNow.tr,
                      onPressed: null,
                      hasArrow: true,
                    ),
            ),
            const AppGap.s6(),
            AuthLinkText(
              sentence: AppStrings.createAccountHaveAccountPrompt.tr,
              links: {
                'link': (
                  label: AppStrings.createAccountLoginNow.tr,
                  onTap: Get.back<void>,
                ),
              },
            ),
          ],
        ),
      ),
      footer: AuthLinkText.note(
        sentence: AppStrings.createAccountTermsPrompt.tr,
        links: {
          'terms': (
            label: AppStrings.createAccountTermsConditions.tr,
            onTap: showDemoNotice,
          ),
          'privacy': (
            label: AppStrings.createAccountPrivacyPolicyLink.tr,
            onTap: showDemoNotice,
          ),
        },
      ),
    );
  }
}
