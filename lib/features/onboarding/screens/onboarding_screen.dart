// ────────────────────────────────────────────────────────────────
// OnboardingScreen
// PageView of 3 slides > illustration + info texts > dot indicator
// > Get Started button. Auto-advances between slides on a timer. On a short
// screen (a phone on its side) a slide puts the texts beside the illustration
// instead of under it, since there is no height for both.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/color_tokens.dart';
import '../../home/widgets/home_content_width.dart';

// Figma resolves this screen's Primary/Fixed variables to the Boby (blue)
// brand mode, not the app's default brand — see splash_screen.dart.
ColorScheme _onboardingColorScheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? ColorTokens.darkScheme(AppBrand.boby)
      : ColorTokens.lightScheme(AppBrand.boby);
}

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
    image: 'assets/images/onboarding_1.svg',
    titleKey: LabelKeys.onboardingTitle1,
    subtitleKey: LabelKeys.onboardingSubtitle1,
  ),
  _OnboardingPageData(
    image: 'assets/images/onboarding_2.svg',
    titleKey: LabelKeys.onboardingTitle2,
    subtitleKey: LabelKeys.onboardingSubtitle2,
  ),
  _OnboardingPageData(
    image: 'assets/images/onboarding_3.svg',
    titleKey: LabelKeys.onboardingTitle3,
    subtitleKey: LabelKeys.onboardingSubtitle3,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _autoScrollInterval = Duration(seconds: 3);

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
        duration: const Duration(milliseconds: 400),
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
    final colorScheme = _onboardingColorScheme(context);

    return Scaffold(
      backgroundColor: colorScheme.surfaceBright,
      body: SafeArea(
        child: HomeContentWidth(
          child: Padding(
            padding: const EdgeInsets.all(16),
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
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: _Dot(
                          active: index == _currentPage,
                          colorScheme: colorScheme,
                        ),
                      ),
                    ),
                  ),
                ),
                // ── Button ──
                SizedBox(
                  width: double.infinity,
                  child: SpringPress.builder(
                    pressedScale: ThemeConstants.pressScaleWide,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(100),
                      onTap: () => Get.offNamed(AppRoutes.login),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        child: Center(
                          child: Text(
                            LabelKeys.onboardingGetStarted.tr,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.15,
                                  color: colorScheme.onInverseSurface,
                                ),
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
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({required this.data});

  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final colorScheme = _onboardingColorScheme(context);
    final textTheme = Theme.of(context).textTheme;
    final illustration = SvgPicture.asset(data.image, fit: BoxFit.contain);
    final texts = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          data.titleKey.tr,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          data.subtitleKey.tr,
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
            letterSpacing: 0.25,
          ),
        ),
      ],
    );

    // On a short screen the texts sit beside the illustration, which takes the
    // slide's height; otherwise they sit under it.
    if (ScreenSize.isShort(context)) {
      return Row(
        spacing: 24,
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

class _Dot extends StatelessWidget {
  const _Dot({required this.active, required this.colorScheme});

  final bool active;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 24 : 6,
      height: 6,
      decoration: BoxDecoration(
        color: (active ? colorScheme.primary : colorScheme.primaryFixedDim)
            .withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
