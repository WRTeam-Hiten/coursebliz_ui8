// ────────────────────────────────────────────────────────────────
// ResetLinkSentScreen
// Logo + brand name > white card (illustration, title, subtitle,
// resend link) > Open Mail App button, with a round back button at the top
// corner so the screen is not a dead end.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/auth_logo.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/color_tokens.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';
import '../../home/widgets/home_content_width.dart';

// Figma resolves this screen's Primary/Fixed variables to the Boby (blue)
// brand mode, not the app's default brand — see login_screen.dart.
ColorScheme _resetLinkSentColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

class ResetLinkSentScreen extends StatelessWidget {
  const ResetLinkSentScreen({super.key});

  // The picture on a short screen, where Figma's square one would not fit.
  static const double _shortIllustrationHeight = 140;

  @override
  Widget build(BuildContext context) {
    final colorScheme = _resetLinkSentColorScheme(context);
    final textTheme = Theme.of(context).textTheme;

    final short = ScreenSize.isShort(context);
    final logo = AuthLogo(color: colorScheme.onSurface);
    // A short screen has no height for a square picture: it is a fixed strip.
    final illustration = short
        ? SizedBox(
            height: _shortIllustrationHeight,
            child: Image.asset(
              'assets/images/reset_link_sent.png',
              fit: BoxFit.contain,
            ),
          )
        : AspectRatio(
            aspectRatio: 1,
            child: Align(
              alignment: const Alignment(0, 0.17),
              child: Image.asset(
                'assets/images/reset_link_sent.png',
                height: 222,
                fit: BoxFit.contain,
              ),
            ),
          );
    final card = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          illustration,
          const SizedBox(height: 24),
          // ── Texts ──
          Text(
            LabelKeys.resetLinkSentTitle.tr,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            LabelKeys.resetLinkSentSubtitle.tr,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 0.25,
            ),
          ),
          const SizedBox(height: 24),
          // ── Resend link ──
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: LabelKeys.resetLinkSentDidNotGetEmail.tr,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                ),
                TextSpan(
                  text: LabelKeys.resetLinkSentSendAgain.tr,
                  style: textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6E8CFB),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF6E8CFB),
                  ),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
    final mailButton = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: colorScheme.inverseSurface,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            LabelKeys.resetLinkSentOpenMailApp.tr,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              letterSpacing: 0.15,
              color: colorScheme.onInverseSurface,
            ),
          ),
          const SizedBox(width: 12),
          SvgPicture.asset(
            'assets/images/login_arrow_right.svg',
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(
              colorScheme.onInverseSurface,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: colorScheme.primaryFixed,
      body: SafeArea(
        child: HomeContentWidth(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: short
                    // The logo and the button take the left, and the card scrolls on
                    // its own beside them.
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 16,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(child: Center(child: logo)),
                                mailButton,
                              ],
                            ),
                          ),
                          Expanded(child: SingleChildScrollView(child: card)),
                        ],
                      )
                    : Column(
                        children: [
                          // ── Scrollable content ──
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  logo,
                                  const SizedBox(height: 12),
                                  card,
                                ],
                              ),
                            ),
                          ),
                          mailButton,
                        ],
                      ),
              ),
              PositionedDirectional(
                top: ThemeConstants.spacing16,
                start: ThemeConstants.spacing16,
                child: CategoryCoursesIconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: Get.back,
                  color: colorScheme.surfaceContainerLowest,
                  child: const CategoryCoursesBackArrow(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
