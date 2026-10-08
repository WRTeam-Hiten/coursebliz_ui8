// ────────────────────────────────────────────────────────────────
// SpringFill
// Drives a progress bar's first fill: [builder] is given how far along the fill
// is, 0 when the bar first appears up to 1 when it has reached its value (a
// hair past it while the slow spring settles, so a bar should clamp what it
// draws), and draws the bar and the figure beside it from that. Bars that
// appear in the same frame fill one after another; with a route that is still
// opening, the first waits a moment for it. A phone set to reduce motion shows
// them full at once.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/constants/spring_constants.dart';
import '../../core/constants/theme_constants.dart';
import '../utils/frame_order.dart';
import '../utils/spring_animation.dart';

// The bars built in the current frame, in the order they were built.
final FrameOrder _fillOrder = FrameOrder();

class SpringFill extends StatefulWidget {
  const SpringFill({super.key, required this.builder});

  final Widget Function(BuildContext context, double fill) builder;

  @override
  State<SpringFill> createState() => _SpringFillState();
}

class _SpringFillState extends State<SpringFill>
    with SingleTickerProviderStateMixin {
  // Unbounded: the spring takes the fill a little past 1.
  late final AnimationController _fill = AnimationController.unbounded(
    vsync: this,
  );
  Timer? _wait;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Plays once, when the bar is first built; the checks read the inherited
    // MediaQuery and route, which initState cannot.
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _fill.value = 1;
      return;
    }

    final opening =
        ModalRoute.of(context)?.animation?.status != AnimationStatus.completed;
    final place = math.min(_fillOrder.next(), ThemeConstants.fillStaggerSteps);
    final delay =
        (opening ? ThemeConstants.fillScreenDelay : Duration.zero) +
        ThemeConstants.fillStagger * place;
    if (delay == Duration.zero) {
      _start();
    } else {
      _wait = Timer(delay, _start);
    }
  }

  void _start() {
    if (mounted) _fill.springTo(1, SpringConstants.spatialSlow);
  }

  @override
  void dispose() {
    _wait?.cancel();
    _fill.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _fill,
      builder: (context, _) => widget.builder(context, _fill.value),
    );
  }
}
