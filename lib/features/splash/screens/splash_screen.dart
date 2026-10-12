// ────────────────────────────────────────────────────────────────
// SplashScreen
// Stack > centered brand logo + name > bottom footer credit, both set in
// Figma's Google Sans Flex type roles so the text looks the same on every
// device instead of falling back to the platform's own font.
// Navigates to the onboarding screen after a 3 second delay.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/color_tokens.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 3), () {
      Get.offNamed(AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const FigmaTextTheme(child: _SplashBody());
  }
}

class _SplashBody extends StatelessWidget {
  const _SplashBody();

  @override
  Widget build(BuildContext context) {
    // Figma resolves this screen's `Primary`/`On Primary` variables to the
    // Boby (blue) brand mode (#6e8cfb / #f4f6ff), not the app's default
    // brand — so the scheme is built directly rather than read from Theme.
    final colorScheme = Theme.of(context).brightness == Brightness.dark
        ? ColorTokens.darkScheme(AppBrand.boby)
        : ColorTokens.lightScheme(AppBrand.boby);
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: colorScheme.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: colorScheme.primary,
        body: Stack(
          children: [
            // ── Brand ──
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/images/foxora_logo.svg',
                    width: 97.32,
                    height: 146.53,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    LabelKeys.splashBrandName.tr,
                    style: textTheme.headlineMedium?.copyWith(
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ),
            // ── Footer (lifted clear of the home indicator / nav bar) ──
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  ThemeConstants.spacing16,
                  ThemeConstants.spacing16,
                  ThemeConstants.spacing16,
                  ThemeConstants.spacing16 +
                      MediaQuery.paddingOf(context).bottom,
                ),
                // Centered text, so on a narrow phone or at a large text size
                // the credit wraps into even lines instead of one cut off.
                child: Text(
                  LabelKeys.splashFooterCredit.tr,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
