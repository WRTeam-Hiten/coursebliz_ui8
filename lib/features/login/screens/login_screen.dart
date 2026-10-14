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

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/auth_logo.dart';
import '../../../commons/widgets/input_field_icons.dart';
import '../../../commons/widgets/scale_down_to_width.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../core/theme/app_text_theme.dart';
import '../../../core/theme/color_tokens.dart';
import '../widgets/forgot_password_sheet.dart';
import '../../home/widgets/home_content_width.dart';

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

    final logo = AuthLogo(color: colorScheme.onSurface);
    final card = Container(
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
            leading: InputEmailIcon(color: iconColor(_emailController)),
          ),
          const SizedBox(height: 12),
          _LoginTextField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            hintText: LabelKeys.loginPasswordHint.tr,
            obscureText: _obscurePassword,
            leading: InputFieldIcon.lock(color: iconColor(_passwordController)),
            trailing: GestureDetector(
              onTap: () => setState(() => _obscurePassword = !_obscurePassword),
              child: InputVisibilityIcon(
                obscured: _obscurePassword,
                color: iconColor(_passwordController),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Scales down to the card's width on a narrow phone or at a large
          // text size, rather than running off its edge.
          ScaleDownToWidth(
            child: IntrinsicWidth(
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _rememberMe = !_rememberMe),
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
                  // Keeps the two labels apart when the row has to scale down.
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => ForgotPasswordSheet.show(context),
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
            ),
          ),
          const SizedBox(height: 16),
          // ── Login Now (grey when empty, fills once email & password are entered) ──
          SpringPress.builder(
            enabled: isFormFilled,
            pressedScale: ThemeConstants.pressScaleWide,
            child: InkWell(
              borderRadius: BorderRadius.circular(100),
              onTap: isFormFilled
                  ? () => Get.offAllNamed(AppRoutes.home)
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      LabelKeys.loginNow.tr,
                      // Figma's Type/title/medium, in Google Sans Flex.
                      style: AppTextTheme.figmaTextTheme.titleMedium?.copyWith(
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
            ),
            builder: (context, pressAmount, inkWell) => SizedBox(
              width: double.infinity,
              child: Material(
                color: SpringPress.pressedFill(
                  isFormFilled
                      ? colorScheme.inverseSurface
                      : colorScheme.surfaceDim,
                  pressAmount,
                ),
                animationDuration: Duration.zero,
                shape: const StadiumBorder(),
                child: inkWell,
              ),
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
            onTap: () => Get.offAllNamed(AppRoutes.home),
          ),
          const SizedBox(height: 12),
          _SocialButton(
            icon: SvgPicture.asset(
              'assets/images/login_google.svg',
              width: 24,
              height: 24,
            ),
            label: LabelKeys.loginWithGoogle.tr,
            onTap: () => Get.offAllNamed(AppRoutes.home),
          ),
        ],
      ),
    );
    final skipButton = SpringPress.builder(
      pressedScale: ThemeConstants.pressScaleWide,
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () => Get.offAllNamed(AppRoutes.home),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
    );

    return Scaffold(
      backgroundColor: colorScheme.primaryFixed,
      body: SafeArea(
        child: HomeContentWidth(
          child: ScreenSize.isShort(context)
              // A short screen (a phone on its side) has no height for the logo
              // above the card: the logo and the skip button take the left,
              // and the card scrolls on its own beside them.
              ? Padding(
                  padding: const EdgeInsets.all(ThemeConstants.spacing16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: ThemeConstants.spacing16,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(child: Center(child: logo)),
                            skipButton,
                          ],
                        ),
                      ),
                      Expanded(child: SingleChildScrollView(child: card)),
                    ],
                  ),
                )
              // The skip button sits at the foot of the screen while there is
              // room, and scrolls on under the card once the keyboard (or a
              // small screen) takes it, instead of staying pinned and cutting
              // the card off above it.
              : LayoutBuilder(
                  builder: (context, constraints) {
                    const padding = EdgeInsets.all(ThemeConstants.spacing16);
                    return SingleChildScrollView(
                      padding: padding,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - padding.vertical,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [logo, card],
                            ),
                            skipButton,
                          ],
                        ),
                      ),
                    );
                  },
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
  const _SocialButton({required this.icon, required this.label, this.onTap});

  final Widget icon;
  final String label;

  // Null leaves the button as a still pill: one that does nothing when tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(14);

    final content = Padding(
      padding: const EdgeInsets.all(12),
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

    final onTap = this.onTap;
    if (onTap == null) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: radius,
        ),
        child: content,
      );
    }

    return SpringPress.builder(
      pressedScale: ThemeConstants.pressScaleWide,
      child: InkWell(borderRadius: radius, onTap: onTap, child: content),
      builder: (context, pressAmount, inkWell) => SizedBox(
        width: double.infinity,
        child: Material(
          color: SpringPress.pressedFill(
            colorScheme.surfaceContainerLow,
            pressAmount,
          ),
          animationDuration: Duration.zero,
          borderRadius: radius,
          child: inkWell,
        ),
      ),
    );
  }
}
