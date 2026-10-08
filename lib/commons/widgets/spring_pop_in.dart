// ────────────────────────────────────────────────────────────────
// SpringPopIn
// One-shot entrance for a card or chip: it grows from half size on a bouncy
// spring, kicked so it goes past full size and settles, while it fades in.
// Those built in the same frame pop in one after another. When they appear
// with a route that is still opening (the filter sheet rising), the first waits
// a moment for it. A phone set to reduce motion shows them at once.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/spring_constants.dart';
import '../../core/constants/theme_constants.dart';
import '../utils/frame_order.dart';
import '../utils/spring_animation.dart';

// The cards built in the current frame, in the order they were built.
final FrameOrder _popOrder = FrameOrder();

class SpringPopIn extends StatefulWidget {
  const SpringPopIn({super.key, required this.child});

  final Widget child;

  @override
  State<SpringPopIn> createState() => _SpringPopInState();
}

class _SpringPopInState extends State<SpringPopIn>
    with TickerProviderStateMixin {
  // Unbounded: the kick takes the scale past 1.
  late final AnimationController _scale = AnimationController.unbounded(
    vsync: this,
    value: ThemeConstants.popStartScale,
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
    final place = math.min(_popOrder.next(), ThemeConstants.popStaggerSteps);
    final delay =
        (opening ? ThemeConstants.popSheetDelay : Duration.zero) +
        ThemeConstants.popStagger * place;
    if (delay == Duration.zero) {
      _enter();
    } else {
      _wait = Timer(delay, _enter);
    }
  }

  void _enter() {
    if (!mounted) return;
    _scale.springTo(
      1,
      SpringConstants.celebration,
      velocity: ThemeConstants.popKick,
    );
    _fade.springTo(1, SpringConstants.effectsDefault);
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
