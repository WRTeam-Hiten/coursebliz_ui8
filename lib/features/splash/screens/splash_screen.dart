// ────────────────────────────────────────────────────────────────
// SplashScreen
// Stack > centered fox mark + brand name > bottom footer credit, set in the
// app's Google Sans Flex type roles. The splash is a fixed brand fill, so it
// is drawn with the light theme whichever theme mode is in use.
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
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_brand.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/core/theme/app_text_theme.dart';
import 'package:foxora/core/theme/app_theme.dart';
import 'package:foxora/features/splash/constants/splash_constants.dart';
import 'package:foxora/features/splash/widgets/splash_beam.dart';
import 'package:foxora/features/splash/widgets/splash_fox_mark.dart';
import 'package:foxora/features/splash/widgets/splash_motion.dart';
import 'package:foxora/features/splash/widgets/splash_reveal.dart';
import 'package:foxora/features/splash/widgets/splash_title.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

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
    if (mounted) unawaited(Get.offNamed<void>(AppRoutes.onboarding));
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
    // A fixed brand fill: drawn with the light theme in both theme modes, so
    // it looks the same in each. The circle it opens with is the next
    // screen's background in the theme actually in use.
    final revealColor = context.colors.surfaceBright;
    return Theme(
      data: AppTheme.light(
        AppBrand.shipped,
        AppTextTheme.baseFontFamilyFallback(Localizations.localeOf(context)),
      ),
      child: _SplashBody(
        frame: _frame,
        markLink: _markLink,
        revealColor: revealColor,
      ),
    );
  }
}

class _SplashBody extends StatelessWidget {
  const _SplashBody({
    required this.frame,
    required this.markLink,
    required this.revealColor,
  });

  final ValueListenable<SplashFrame> frame;
  final LayerLink markLink;

  // The onboarding screen's own background.
  final Color revealColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.text;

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
                    text: AppStrings.splashBrandName.tr,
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
                  AppSpacing.s4,
                  AppSpacing.s4,
                  AppSpacing.s4,
                  AppSpacing.s4 + MediaQuery.paddingOf(context).bottom,
                ),
                child: _SplashFooter(
                  frame: frame,
                  // Centered text, so on a narrow phone or at a large text size
                  // the credit wraps into even lines instead of one cut off.
                  child: Text(
                    AppStrings.splashFooterCredit.tr,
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
              color: revealColor,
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
