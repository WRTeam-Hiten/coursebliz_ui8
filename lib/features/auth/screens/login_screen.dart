// ────────────────────────────────────────────────────────────────
// LoginScreen
// Logo + brand name > white card (welcome text, email/password form,
// Remember Me / Forgot Password, Login Now, the create-account prompt, the
// Apple and Google logins) > Skip For Now button (AuthScaffold). The form is
// validated on Login Now, which stays grey until both fields hold text.
// Local state: the form, its two controllers and Remember Me.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_input_email_icon.dart';
import 'package:foxora/commons/widgets/app_input_field_icon.dart';
import 'package:foxora/commons/widgets/app_text_field.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/core/theme/app_text_theme.dart';
import 'package:foxora/features/auth/widgets/auth_button.dart';
import 'package:foxora/features/auth/widgets/auth_card.dart';
import 'package:foxora/features/auth/widgets/auth_form.dart';
import 'package:foxora/features/auth/widgets/auth_link_text.dart';
import 'package:foxora/features/auth/widgets/auth_scaffold.dart';
import 'package:foxora/features/auth/widgets/forgot_password_sheet.dart';
import 'package:foxora/features/auth/widgets/login_remember_row.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/validators.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(
    text: AppStrings.loginEmailValue.tr,
  );
  final _passwordController = TextEditingController();
  late final Listenable _fields = Listenable.merge([
    _emailController,
    _passwordController,
  ]);
  bool _isRemembered = false;

  // Off until the first submit, so the fields are not flagged while the user
  // is still filling them in.
  bool _showErrors = false;

  bool get _isFormFilled =>
      _emailController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  // Demo login: any valid email and password signs in.
  void _submit() {
    setState(() => _showErrors = true);
    if (_formKey.currentState?.validate() ?? false) _openHome();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      card: AuthForm(
        formKey: _formKey,
        showErrors: _showErrors,
        child: AuthCard(
          title: AppStrings.loginWelcomeBack.tr,
          subtitle: AppStrings.loginSubtitle.tr,
          children: [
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
              hint: AppStrings.loginPasswordHint.tr,
              obscureText: true,
              prefixIcon: (color) => AppInputFieldIcon.lock(color: color),
              validator: Validators.required,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _submit(),
            ),
            const AppGap.s3(),
            LoginRememberRow(
              isChecked: _isRemembered,
              onToggle: () => setState(() => _isRemembered = !_isRemembered),
              onForgotPassword: () => unawaited(ForgotPasswordSheet.show()),
            ),
            const AppGap.s4(),
            // Grey while a field is empty; dark once both hold text.
            ListenableBuilder(
              listenable: _fields,
              builder: (context, _) => AppButton.dark(
                label: AppStrings.loginNow.tr,
                onPressed: _isFormFilled ? _submit : null,
                icon: AppAssets.homeArrowRight,
                // Figma's Type/title/medium, in Google Sans Flex.
                labelStyle: AppTextTheme.textTheme.titleMedium,
              ),
            ),
            const AppGap.s6(),
            AuthLinkText(
              sentence: AppStrings.loginNoAccountPrompt.tr,
              links: {
                'link': (
                  label: AppStrings.loginCreateAccount.tr,
                  onTap: () =>
                      unawaited(Get.toNamed<void>(AppRoutes.createAccount)),
                ),
              },
            ),
            const AppGap.s6(),
            _SocialButton(
              logo: AppAssets.loginApple,
              label: AppStrings.loginWithApple.tr,
            ),
            const AppGap.s3(),
            _SocialButton(
              logo: AppAssets.loginGoogle,
              label: AppStrings.loginWithGoogle.tr,
            ),
          ],
        ),
      ),
      footer: AuthButton.tonal(
        label: AppStrings.loginSkipForNow.tr,
        onPressed: _openHome,
      ),
    );
  }
}

void _openHome() => unawaited(Get.offAllNamed<void>(AppRoutes.home));

// "Login With Apple / Google": the light 14-round button with the brand logo
// before a semi-bold label. Signs in straight away (the demo has no provider).
class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.logo, required this.label});

  final String logo;
  final String label;

  // Figma's label tracking.
  static const double _letterSpacing = 0.1;

  @override
  Widget build(BuildContext context) {
    return AppButton.medium(
      label: label,
      onPressed: _openHome,
      leading: AppIcon(logo, size: AppIconSize.s24),
      labelStyle: context.text.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: _letterSpacing,
      ),
    );
  }
}
