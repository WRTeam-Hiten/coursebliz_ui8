// ────────────────────────────────────────────────────────────────
// AppSpringPopIn
// One-shot entrance for a card or chip: it grows from half size on a bouncy
// spring, kicked so it goes past full size and settles, while it fades in.
// Those built in the same frame pop in one after another. When they appear
// with a route that is still opening (the filter sheet rising), the first waits
// a moment for it. A phone set to reduce motion shows them at once.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/core/constants/spring_constants.dart';

import 'package:foxora/utils/frame_order.dart';
import 'package:foxora/utils/spring_animation.dart';

// The cards built in the current frame, in the order they were built.
final FrameOrder _popOrder = FrameOrder();

/// Pops its child in from small with a spring overshoot, staggered with its siblings.
class AppSpringPopIn extends StatefulWidget {
  /// Pops [child] in when it first appears.
  const AppSpringPopIn({required this.child, super.key});

  static const double _startScale = 0.5;
  static const double _kick = 3;
  static const Duration _sheetDelay = Duration(milliseconds: 160);
  static const Duration _stagger = Duration(milliseconds: 45);
  static const int _staggerSteps = 5;

  /// The content that pops in.
  final Widget child;

  @override
  State<AppSpringPopIn> createState() => _SpringPopInState();
}

class _SpringPopInState extends State<AppSpringPopIn>
    with TickerProviderStateMixin {
  // Unbounded: the kick takes the scale past 1.
  late final AnimationController _scale = AnimationController.unbounded(
    vsync: this,
    value: AppSpringPopIn._startScale,
  );
  late final AnimationController _fade = AnimationController.unbounded(
    vsync: this,
  );
  Timer? _wait;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Plays once, when the card is first built; the checks read the inherited
    // MediaQuery and route, which initState cannot.
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _scale.value = 1;
      _fade.value = 1;
      return;
    }

    final opening =
        ModalRoute.of(context)?.animation?.status != AnimationStatus.completed;
    final place = math.min(_popOrder.next(), AppSpringPopIn._staggerSteps);
    final delay =
        (opening ? AppSpringPopIn._sheetDelay : Duration.zero) +
        AppSpringPopIn._stagger * place;
    if (delay == Duration.zero) {
      _enter();
    } else {
      _wait = Timer(delay, _enter);
    }
  }

  void _enter() {
    if (!mounted) return;
    unawaited(
      _scale.springTo(
        1,
        SpringConstants.celebration,
        velocity: AppSpringPopIn._kick,
      ),
    );
    unawaited(_fade.springTo(1, SpringConstants.effectsDefault));
  }

  @override
  void dispose() {
    _wait?.cancel();
    _scale.dispose();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_scale, _fade]),
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _fade.value.clamp(0.0, 1.0),
        child: Transform.scale(scale: _scale.value, child: child),
      ),
    );
  }
}
