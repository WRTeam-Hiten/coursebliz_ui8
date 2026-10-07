// ────────────────────────────────────────────────────────────────
// LoginScreen
// Logo + brand name > white card (welcome text, email/password
// form, remember me / forget password, Login Now, social logins)
// > Skip For Now button
// ────────────────────────────────────────────────────────────────
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/input_field_icons.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../core/theme/color_tokens.dart';
import '../widgets/forgot_password_sheet.dart';

// Figma resolves this screen's Primary/Fixed variables to the Boby (blue)
// brand mode, not the app's default brand — see splash_screen.dart.
ColorScheme _loginColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(
    text: LabelKeys.loginEmailValue.tr,
  );
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _createAccountTapRecognizer = TapGestureRecognizer();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(_onFocusChange);
    _passwordFocusNode.addListener(_onFocusChange);
    _emailController.addListener(_onFocusChange);
    _passwordController.addListener(_onFocusChange);
    _createAccountTapRecognizer.onTap = () =>
        Get.toNamed(AppRoutes.createAccount);
  }

  void _onFocusChange() => setState(() {});

  @override
  void dispose() {
    _emailFocusNode.removeListener(_onFocusChange);
    _passwordFocusNode.removeListener(_onFocusChange);
    _emailController.removeListener(_onFocusChange);
    _passwordController.removeListener(_onFocusChange);
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _createAccountTapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = _loginColorScheme(context);
    final textTheme = Theme.of(context).textTheme;
    final isFormFilled =
        _emailController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty;
    // Figma: icons are on-surface once a field has a value, on-surface-var
    // while it is still empty.
    Color iconColor(TextEditingController controller) => controller.text.isEmpty
        ? colorScheme.onSurfaceVariant
        : colorScheme.onSurface;

    return Scaffold(
      backgroundColor: colorScheme.primaryFixed,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // ── Scrollable content ──
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ── Logo ──
                      SizedBox(
                        height: 100,
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                'assets/images/login_logo.svg',
                                width: 48,
                                height: 48,
                              ),
                              const SizedBox(width: 16),
                              Text(
                                LabelKeys.splashBrandName.tr,
                                style: textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // ── Card ──
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerLowest,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              LabelKeys.loginWelcomeBack.tr,
                              textAlign: TextAlign.center,
                              style: textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              LabelKeys.loginSubtitle.tr,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                letterSpacing: 0.25,
                              ),
                            ),
                            const SizedBox(height: 24),
                            _LoginTextField(
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              hintText: '',
                              leading: InputEmailIcon(
                                color: iconColor(_emailController),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _LoginTextField(
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              hintText: LabelKeys.loginPasswordHint.tr,
                              obscureText: _obscurePassword,
                              leading: InputFieldIcon.lock(
                                color: iconColor(_passwordController),
                              ),
                              trailing: GestureDetector(
                                onTap: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                child: InputVisibilityIcon(
                                  obscured: _obscurePassword,
                                  color: iconColor(_passwordController),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => setState(
                                    () => _rememberMe = !_rememberMe,
                                  ),
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: _rememberMe
                                          ? colorScheme.primary
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(7),
                                      border: Border.all(
                                        color: _rememberMe
                                            ? colorScheme.primary
                                            : colorScheme.onSurfaceVariant,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: _rememberMe
                                        ? Icon(
                                            Icons.check_rounded,
                                            size: 16,
                                            color: colorScheme.onPrimary,
                                          )
                                        : null,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  LabelKeys.loginRememberMe.tr,
                                  style: textTheme.labelLarge?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () =>
                                      ForgotPasswordSheet.show(context),
                                  child: Text(
                                    LabelKeys.loginForgetPassword.tr,
                                    style: textTheme.labelLarge?.copyWith(
                                      color: colorScheme.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor: colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // ── Login Now (white when empty, fills once email & password are entered) ──
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: isFormFilled
                                    ? colorScheme.inverseSurface
                                    : colorScheme.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(100),
                                border: isFormFilled
                                    ? null
                                    : Border.all(
                                        color: context
                                            .appColorExtension
                                            .outlineDim,
                                      ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    LabelKeys.loginNow.tr,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.15,
                                      color: isFormFilled
                                          ? colorScheme.onInverseSurface
                                          : colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  SvgPicture.asset(
                                    'assets/images/login_arrow_right.svg',
                                    width: 20,
                                    height: 20,
                                    colorFilter: ColorFilter.mode(
                                      isFormFilled
                                          ? colorScheme.onInverseSurface
                                          : colorScheme.onSurfaceVariant,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: LabelKeys.loginNoAccount.tr,
                                    style: textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                  TextSpan(
                                    text: LabelKeys.loginCreateAccount.tr,
                                    style: textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF6E8CFB),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xFF6E8CFB),
                                    ),
                                    recognizer: _createAccountTapRecognizer,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            _SocialButton(
                              icon: SvgPicture.asset(
                                'assets/images/login_apple.svg',
                                width: 24,
                                height: 24,
                              ),
                              label: LabelKeys.loginWithApple.tr,
                            ),
                            const SizedBox(height: 12),
                            _SocialButton(
                              icon: SvgPicture.asset(
                                'assets/images/login_google.svg',
                                width: 24,
                                height: 24,
                              ),
                              label: LabelKeys.loginWithGoogle.tr,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // ── Skip For Now ──
              SpringPress.builder(
                pressedScale: ThemeConstants.pressScaleWide,
                child: InkWell(
                  borderRadius: BorderRadius.circular(100),
                  onTap: () => Get.offAllNamed(AppRoutes.home),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: Center(
                      child: Text(
                        LabelKeys.loginSkipForNow.tr,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.15,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
                builder: (context, pressAmount, inkWell) => Material(
                  color: SpringPress.pressedFill(
                    colorScheme.primaryContainer,
                    pressAmount,
                  ),
                  animationDuration: Duration.zero,
                  borderRadius: BorderRadius.circular(100),
                  child: inkWell,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginTextField extends StatelessWidget {
  const _LoginTextField({
    required this.controller,
    required this.focusNode,
    required this.hintText,
    required this.leading,
    this.trailing,
    this.obscureText = false,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;
  final Widget leading;
  final Widget? trailing;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = _loginColorScheme(context);
    final textTheme = Theme.of(context).textTheme;
    final isFocused = focusNode.hasFocus;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isFocused
            ? colorScheme.surfaceContainerLowest
            : colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFocused
              ? colorScheme.primary
              : context.appColorExtension.outlineDim,
        ),
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              obscureText: obscureText,
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurface,
              ),
              decoration: InputDecoration.collapsed(
                hintText: hintText,
                hintStyle: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.icon, required this.label});

  final Widget icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
