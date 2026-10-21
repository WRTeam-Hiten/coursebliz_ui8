// ────────────────────────────────────────────────────────────────
// AppFadeSlideIn
// One-shot entrance: fades in while rising into place. The rise runs on a
// spring that settles a hair past its place, the fade on a calmer one. Vertical
// only, so it needs no RTL handling.
//
// Sections that are built in the same frame (a screen opening, or the rows of
// a list that first fill the view) enter one after another, each starting
// AppFadeSlideIn._entranceStagger after the one before it, so the screen fills
// in from the top down. A section built on its own, such as a row scrolled into
// view later, starts at once. A phone set to reduce motion shows every section
// where it belongs, with no rise, fade or wait.
//
// In a bottom-bar tab, which stays built once it has been opened, the entrance
// plays again each time the tab is shown again (see AppTabArrival), from the
// start and in the same order.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_tab_arrival.dart';
import 'package:foxora/core/constants/spring_constants.dart';

import 'package:foxora/utils/frame_order.dart';
import 'package:foxora/utils/spring_animation.dart';

/// Fades its child in while it rises into place, staggered with its siblings.
class AppFadeSlideIn extends StatefulWidget {
  /// Plays the entrance on [child] when it first appears.
  const AppFadeSlideIn({required this.child, super.key});

  static const double _entranceOffset = 30;
  static const Duration _entranceStagger = Duration(milliseconds: 75);
  static const int _entranceStaggerSteps = 5;

  /// The content that enters.
  final Widget child;

  @override
  State<AppFadeSlideIn> createState() => _FadeSlideInState();
}

// The sections built in the current frame, in the order they were built.
final FrameOrder _entranceOrder = FrameOrder();

class _FadeSlideInState extends State<AppFadeSlideIn>
    with TickerProviderStateMixin, AppTabArrivalListener<AppFadeSlideIn> {
  // How far the section has risen, 0 to 1. Unbounded: the spring takes it a
  // little past its place before it settles.
  late final AnimationController _rise = AnimationController.unbounded(
    vsync: this,
  );
  late final AnimationController _fade = AnimationController.unbounded(
    vsync: this,
  );
  Timer? _wait;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The entrance plays once, when the section is first built; the check
    // reads MediaQuery, which initState cannot.
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _rise.value = 1;
      _fade.value = 1;
      return;
    }

    _play();
  }

  // Waits for its place in the line, then enters.
  void _play() {
    final place = math.min(
      _entranceOrder.next(),
      AppFadeSlideIn._entranceStaggerSteps,
    );
    if (place == 0) {
      _enter();
    } else {
      _wait = Timer(AppFadeSlideIn._entranceStagger * place, _enter);
    }
  }

  // The tab it sits in is shown again: back to unseen, then the entrance.
  @override
  void onTabArrival() {
    if (MediaQuery.disableAnimationsOf(context)) return;
    _wait?.cancel();
    _rise.value = 0;
    _fade.value = 0;
    _play();
  }

  void _enter() {
    if (!mounted) return;
    unawaited(_rise.springTo(1, SpringConstants.spatialDefault));
    unawaited(_fade.springTo(1, SpringConstants.effectsDefault));
  }

  @override
  void dispose() {
    _wait?.cancel();
    _rise.dispose();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_rise, _fade]),
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _fade.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(
              0,
              (1 - _rise.value) * AppFadeSlideIn._entranceOffset,
            ),
            child: child,
          ),
        );
      },
    );
  }
}
