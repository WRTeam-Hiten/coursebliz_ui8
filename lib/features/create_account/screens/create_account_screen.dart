// ────────────────────────────────────────────────────────────────
// CreateAccountScreen
// Logo + brand name > white card (title, name/email/password/confirm
// form, Create Now, already have an account) > terms & privacy footer
// pinned to the bottom
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../core/theme/color_tokens.dart';

// Figma resolves this screen's Primary/Fixed variables to the Boby (blue)
// brand mode, not the app's default brand — see login_screen.dart.
ColorScheme _createAccountColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _nameController = TextEditingController(
    text: LabelKeys.createAccountNameValue.tr,
  );
  final _emailController = TextEditingController(
    text: LabelKeys.createAccountEmailValue.tr,
  );
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  final _loginNowTapRecognizer = TapGestureRecognizer();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _nameFocusNode.addListener(_onFocusChange);
    _emailFocusNode.addListener(_onFocusChange);
    _passwordFocusNode.addListener(_onFocusChange);
    _confirmPasswordFocusNode.addListener(_onFocusChange);
    _nameController.addListener(_onFocusChange);
    _emailController.addListener(_onFocusChange);
    _passwordController.addListener(_onFocusChange);
    _confirmPasswordController.addListener(_onFocusChange);
    _loginNowTapRecognizer.onTap = () => Get.back();
  }

  void _onFocusChange() => setState(() {});

  @override
  void dispose() {
    _nameFocusNode.removeListener(_onFocusChange);
    _emailFocusNode.removeListener(_onFocusChange);
    _passwordFocusNode.removeListener(_onFocusChange);
    _confirmPasswordFocusNode.removeListener(_onFocusChange);
    _nameController.removeListener(_onFocusChange);
    _emailController.removeListener(_onFocusChange);
    _passwordController.removeListener(_onFocusChange);
    _confirmPasswordController.removeListener(_onFocusChange);
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    _loginNowTapRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = _createAccountColorScheme(context);
    final textTheme = Theme.of(context).textTheme;
    final isFormFilled =
        _nameController.text.trim().isNotEmpty &&
        _emailController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty &&
        _confirmPasswordController.text.isNotEmpty;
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
          // Min-height column so the terms footer pins to the bottom like
          // Figma, while still scrolling on short screens / with the keyboard.
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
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
                              LabelKeys.createAccountTitle.tr,
                              textAlign: TextAlign.center,
                              style: textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              LabelKeys.createAccountSubtitle.tr,
                              textAlign: TextAlign.center,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                letterSpacing: 0.25,
                              ),
                            ),
                            const SizedBox(height: 24),
                            _CreateAccountTextField(
                              controller: _nameController,
                              focusNode: _nameFocusNode,
                              hintText: '',
                              leading: _FieldIcon(
                                asset: 'assets/images/create_account_user.svg',
                                color: iconColor(_nameController),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _CreateAccountTextField(
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              hintText: '',
                              leading: _EmailIcon(
                                color: iconColor(_emailController),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _CreateAccountTextField(
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              hintText: LabelKeys.createAccountPasswordHint.tr,
                              obscureText: _obscurePassword,
                              leading: _FieldIcon(
                                asset: 'assets/images/create_account_lock.svg',
                                color: iconColor(_passwordController),
                              ),
                              trailing: GestureDetector(
                                onTap: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                child: _VisibilityIcon(
                                  obscured: _obscurePassword,
                                  color: iconColor(_passwordController),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            _CreateAccountTextField(
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocusNode,
                              hintText:
                                  LabelKeys.createAccountConfirmPasswordHint.tr,
                              obscureText: _obscureConfirmPassword,
                              leading: _FieldIcon(
                                asset: 'assets/images/create_account_lock.svg',
                                color: iconColor(_confirmPasswordController),
                              ),
                              trailing: GestureDetector(
                                onTap: () => setState(
                                  () => _obscureConfirmPassword =
                                      !_obscureConfirmPassword,
                                ),
                                child: _VisibilityIcon(
                                  obscured: _obscureConfirmPassword,
                                  color: iconColor(_confirmPasswordController),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            // ── Create Now (white when empty, fills once every field is entered) ──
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
                                    LabelKeys.createAccountCreateNow.tr,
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
                                    'assets/images/create_account_arrow_right.svg',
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
                                    text: LabelKeys.createAccountHaveAccount.tr,
                                    style: textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: colorScheme.onSurface,
                                    ),
                                  ),
                                  TextSpan(
                                    text: LabelKeys.createAccountLoginNow.tr,
                                    style: textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF6E8CFB),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xFF6E8CFB),
                                    ),
                                    recognizer: _loginNowTapRecognizer,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Spacer(),
                      // ── Terms & Privacy footer ──
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: LabelKeys.createAccountTermsAgreePrefix.tr,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            TextSpan(
                              text: LabelKeys.createAccountTermsConditions.tr,
                              style: textTheme.bodySmall?.copyWith(
                                color: const Color(0xFF6E8CFB),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF6E8CFB),
                              ),
                            ),
                            TextSpan(
                              text: LabelKeys.createAccountAndConnector.tr,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            TextSpan(
                              text: LabelKeys.createAccountPrivacyPolicy.tr,
                              style: textTheme.bodySmall?.copyWith(
                                color: const Color(0xFF6E8CFB),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF6E8CFB),
                              ),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 24×24 Iconsax-style field icon exported from Figma, tinted per state.
class _FieldIcon extends StatelessWidget {
  const _FieldIcon({required this.asset, required this.color});

  final String asset;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      asset,
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

// Figma's "sms" icon is two vector layers (envelope + flap) inside a 24×24
// frame, so they're placed at their exact Figma offsets.
class _EmailIcon extends StatelessWidget {
  const _EmailIcon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorFilter = ColorFilter.mode(color, BlendMode.srcIn);
    return SizedBox(
      width: 24,
      height: 24,
      child: Stack(
        children: [
          Positioned(
            left: 1.25,
            top: 2.75,
            child: SvgPicture.asset(
              'assets/images/create_account_sms_body.svg',
              colorFilter: colorFilter,
            ),
          ),
          Positioned(
            left: 6.25,
            top: 9.25,
            child: SvgPicture.asset(
              'assets/images/create_account_sms_flap.svg',
              colorFilter: colorFilter,
            ),
          ),
        ],
      ),
    );
  }
}

// Figma only defines the hidden (eye-slash) state; the revealed state keeps
// a Material eye until a matching Figma icon exists.
class _VisibilityIcon extends StatelessWidget {
  const _VisibilityIcon({required this.obscured, required this.color});

  final bool obscured;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return obscured
        ? _FieldIcon(
            asset: 'assets/images/create_account_eye_slash.svg',
            color: color,
          )
        : Icon(Icons.visibility_outlined, size: 24, color: color);
  }
}

class _CreateAccountTextField extends StatelessWidget {
  const _CreateAccountTextField({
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
    final colorScheme = _createAccountColorScheme(context);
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
