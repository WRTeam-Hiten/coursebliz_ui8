// ────────────────────────────────────────────────────────────────
// ForgotPasswordSheet
// Bottom sheet: heading (title/subtitle + close) > email field
// > bottom action row (Clear / Apply)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/input_field_icons.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../../core/theme/color_tokens.dart';

// Figma resolves this sheet's Primary/Fixed variables to the Boby (blue)
// brand mode, not the app's default brand — see login_screen.dart.
ColorScheme _forgotPasswordColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

class ForgotPasswordSheet extends StatefulWidget {
  const ForgotPasswordSheet({super.key});

  static void show(BuildContext context) {
    Get.bottomSheet(
      const ForgotPasswordSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  final _emailController = TextEditingController(
    text: LabelKeys.forgotPasswordEmailValue.tr,
  );
  final _emailFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(_onFocusChange);
    _emailController.addListener(_onFocusChange);
  }

  void _onFocusChange() => setState(() {});

  @override
  void dispose() {
    _emailFocusNode.removeListener(_onFocusChange);
    _emailController.removeListener(_onFocusChange);
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = _forgotPasswordColorScheme(context);
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surfaceBright,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Heading ──
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          LabelKeys.forgotPasswordTitle.tr,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.15,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          LabelKeys.forgotPasswordSubtitle.tr,
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  SpringPress.builder(
                    pressedScale: ThemeConstants.pressScaleRound,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Get.back(),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ),
                    builder: (context, pressAmount, inkWell) => Material(
                      color: SpringPress.pressedFill(
                        colorScheme.surface,
                        pressAmount,
                      ),
                      animationDuration: Duration.zero,
                      shape: const CircleBorder(),
                      child: inkWell,
                    ),
                  ),
                ],
              ),
            ),
            // ── Form ──
            Padding(
              padding: const EdgeInsets.all(16),
              child: _ForgotPasswordTextField(
                controller: _emailController,
                focusNode: _emailFocusNode,
                // Figma: on-surface once filled, on-surface-var while empty.
                leading: InputEmailIcon(
                  color: _emailController.text.isEmpty
                      ? colorScheme.onSurfaceVariant
                      : colorScheme.onSurface,
                ),
              ),
            ),
            // ── Bottom Action ──
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLowest,
                border: Border(
                  top: BorderSide(color: context.appColorExtension.outlineDim),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceDim,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        LabelKeys.forgotPasswordClear.tr,
                        textAlign: TextAlign.center,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.15,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SpringPress.builder(
                      pressedScale: ThemeConstants.pressScaleWide,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(100),
                        onTap: () {
                          Get.back();
                          Get.toNamed(AppRoutes.resetLinkSent);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          child: Text(
                            LabelKeys.forgotPasswordApply.tr,
                            textAlign: TextAlign.center,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.15,
                              color: colorScheme.onInverseSurface,
                            ),
                          ),
                        ),
                      ),
                      builder: (context, pressAmount, inkWell) => Material(
                        color: SpringPress.pressedFill(
                          colorScheme.inverseSurface,
                          pressAmount,
                        ),
                        animationDuration: Duration.zero,
                        borderRadius: BorderRadius.circular(100),
                        child: inkWell,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ForgotPasswordTextField extends StatelessWidget {
  const _ForgotPasswordTextField({
    required this.controller,
    required this.focusNode,
    required this.leading,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final Widget leading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = _forgotPasswordColorScheme(context);
    final textTheme = Theme.of(context).textTheme;
    final isFocused = focusNode.hasFocus;

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFocused ? colorScheme.primary : colorScheme.outline,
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
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onSurface,
              ),
              decoration: const InputDecoration.collapsed(hintText: ''),
            ),
          ),
        ],
      ),
    );
  }
}
