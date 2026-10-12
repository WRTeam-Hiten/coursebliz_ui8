// ────────────────────────────────────────────────────────────────
// SplashScreen
// Stack > centered fox mark + brand name > bottom footer credit, both set in
// Figma's Google Sans Flex type roles so the text looks the same on every
// device instead of falling back to the platform's own font.
//
// It opens with a 3 second sequence (see splash_motion.dart): the fox traces
// itself and fills like liquid, lands with a squash, the name drops in letter
// by letter, a light beam passes and the footer rises, and the splash opens
// into the onboarding screen from the fox. A phone set to reduce motion shows
// the finished splash for as long and moves on.
//
// The sequence runs on its own clock, which moves it on by at most
// `SplashConstants.maxStep` per frame. The first frames are the heaviest (fonts
// and images load), and on a slow phone one of them could take longer than the
// whole sequence: a clock that follows the wall would carry it straight to the
// end. This one plays every part of it, in slow motion if it has to.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_brand.dart';
import '../../../core/theme/color_tokens.dart';
import '../constants/splash_constants.dart';
import '../widgets/splash_beam.dart';
import '../widgets/splash_fox_mark.dart';
import '../widgets/splash_motion.dart';
import '../widgets/splash_reveal.dart';
import '../widgets/splash_title.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  final ValueNotifier<SplashFrame> _frame = ValueNotifier<SplashFrame>(
    SplashMotion.at(0),
  );
  // The middle of the fox, which the next screen's circle opens from.
  final LayerLink _markLink = LayerLink();

  late final Ticker _clock = createTicker(_onTick);
  Duration _lastTick = Duration.zero;
  double _seconds = 0;
  Timer? _holdTimer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _frame.value = SplashMotion.rest;
      _holdTimer = Timer(SplashConstants.reducedMotionHold, _openOnboarding);
    } else {
      _clock.start();
    }
  }

  void _onTick(Duration elapsed) {
    final step = elapsed - _lastTick;
    _lastTick = elapsed;
    final capped = step < SplashConstants.maxStep
        ? step
        : SplashConstants.maxStep;
    _seconds += capped.inMicroseconds / Duration.microsecondsPerSecond;

    if (_seconds >= SplashConstants.duration) {
      _clock.stop();
      _frame.value = SplashMotion.at(SplashConstants.duration);
      _openOnboarding();
      return;
    }
    _frame.value = SplashMotion.at(_seconds);
  }

  void _openOnboarding() {
    if (mounted) Get.offNamed(AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _holdTimer?.cancel();
    _clock.dispose();
    _frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FigmaTextTheme(
      child: _SplashBody(frame: _frame, markLink: _markLink),
    );
  }
}

class _SplashBody extends StatelessWidget {
  const _SplashBody({required this.frame, required this.markLink});

  final ValueListenable<SplashFrame> frame;
  final LayerLink markLink;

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
                spacing: SplashConstants.titleGap,
                children: [
                  CompositedTransformTarget(
                    link: markLink,
                    child: SplashFoxMark(
                      frame: frame,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                  SplashTitle(
                    text: LabelKeys.splashBrandName.tr,
                    style:
                        textTheme.headlineMedium?.copyWith(
                          color: colorScheme.onPrimary,
                        ) ??
                        const TextStyle(),
                    frame: frame,
                  ),
                ],
              ),
            ),
            // ── Light beam ──
            Positioned.fill(
              child: SplashBeam(frame: frame, color: colorScheme.onPrimary),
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
                child: _SplashFooter(
                  frame: frame,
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
            ),
            // ── Opening into onboarding, over everything ──
            // Not positioned: it has no size of its own, so it sits on the
            // middle of the fox and the circle grows from there.
            SplashReveal(
              link: markLink,
              frame: frame,
              // The onboarding screen's own background.
              color: colorScheme.surfaceBright,
            ),
          ],
        ),
      ),
    );
  }
}

// The footer credit, rising into place and fading in.
class _SplashFooter extends StatelessWidget {
  const _SplashFooter({required this.frame, required this.child});

  final ValueListenable<SplashFrame> frame;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SplashFrame>(
      valueListenable: frame,
      child: child,
      builder: (context, current, child) => Opacity(
        opacity: current.footer,
        child: Transform.translate(
          offset: Offset(
            0,
            (1 - current.footer) * SplashConstants.footerRiseDistance,
          ),
          child: child,
        ),
      ),
    );
  }
}
