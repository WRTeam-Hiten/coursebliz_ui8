// ────────────────────────────────────────────────────────────────
// OnboardingScreen
// PageView of 3 slides > illustration + info texts > dot indicator
// > Get Started button, in the platform font. Auto-advances between slides on a timer. On a short
// screen (a phone on its side) a slide puts the texts beside the illustration
// instead of under it, since there is no height for both.
// Local state: the page in view and the auto-advance timer.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_page_indicator.dart';
import 'package:foxora/commons/widgets/app_platform_text_theme.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:get/get.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.image,
    required this.titleKey,
    required this.subtitleKey,
  });

  final String image;
  final String titleKey;
  final String subtitleKey;
}

const List<_OnboardingPageData> _pages = [
  _OnboardingPageData(
    image: AppAssets.onboarding1,
    titleKey: AppStrings.onboardingTitle1,
    subtitleKey: AppStrings.onboardingSubtitle1,
  ),
  _OnboardingPageData(
    image: AppAssets.onboarding2,
    titleKey: AppStrings.onboardingTitle2,
    subtitleKey: AppStrings.onboardingSubtitle2,
  ),
  _OnboardingPageData(
    image: AppAssets.onboarding3,
    titleKey: AppStrings.onboardingTitle3,
    subtitleKey: AppStrings.onboardingSubtitle3,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _autoScrollInterval = Duration(seconds: 3);
  static const _slideDuration = Duration(milliseconds: 400);

  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _autoScrollTimer;

  @override
  void initState() {
    super.initState();
    _scheduleAutoScroll();
  }

  void _scheduleAutoScroll() {
    _autoScrollTimer?.cancel();
    _autoScrollTimer = Timer(_autoScrollInterval, () {
      final nextPage = (_currentPage + 1) % _pages.length;
      _pageController.animateToPage(
        nextPage,
        duration: _slideDuration,
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPlatformTextTheme(
      child: Scaffold(
        backgroundColor: context.colors.surfaceBright,
        body: SafeArea(
          child: AppContentWidth(
            child: Padding(
              padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
              child: Column(
                children: [
                  // ── Slides ──
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                        _scheduleAutoScroll();
                      },
                      itemBuilder: (context, index) =>
                          _OnboardingPage(data: _pages[index]),
                    ),
                  ),
                  // ── Indicator ──
                  Padding(
                    padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
                    child: Semantics(
                      label: AppStrings.onboardingPageIndicator.trParams({
                        'current': '${_currentPage + 1}',
                        'total': '${_pages.length}',
                      }),
                      child: AppPageIndicator.dots(
                        count: _pages.length,
                        position: _currentPage.toDouble(),
                        tone: AppPageIndicatorTone.brand,
                      ),
                    ),
                  ),
                  // ── Button ──
                  const _GetStartedButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// The dark Get Started pill, its label in the platform font's bold
// title/small; it moves on to Login.
class _GetStartedButton extends StatelessWidget {
  const _GetStartedButton();

  // Figma's label tracking.
  static const double _letterSpacing = 0.15;

  @override
  Widget build(BuildContext context) {
    return AppButton.dark(
      label: AppStrings.onboardingGetStarted.tr,
      onPressed: () => unawaited(Get.offNamed<void>(AppRoutes.login)),
      labelStyle: context.text.titleSmall?.copyWith(
        fontWeight: FontWeight.bold,
        letterSpacing: _letterSpacing,
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.data});

  final _OnboardingPageData data;

  // Figma's subtitle tracking.
  static const double _subtitleLetterSpacing = 0.25;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = context.text;
    final illustration = AppImage(data.image);
    final texts = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          data.titleKey.tr,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: colors.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        const AppGap.s1Half(),
        Text(
          data.subtitleKey.tr,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
            letterSpacing: _subtitleLetterSpacing,
          ),
        ),
      ],
    );

    // On a short screen the texts sit beside the illustration, which takes the
    // slide's height; otherwise they sit under it.
    if (ScreenSize.isShort(context)) {
      return Row(
        spacing: AppSpacing.s6,
        children: [
          Expanded(child: illustration),
          Expanded(child: Center(child: texts)),
        ],
      );
    }
    // The illustration is as wide as the slide, but gives up height to the
    // texts on a small phone, a large text size or a tablet on its side, where
    // a full-width square would not fit above them.
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: AspectRatio(aspectRatio: 1, child: illustration)),
        texts,
      ],
    );
  }
}
