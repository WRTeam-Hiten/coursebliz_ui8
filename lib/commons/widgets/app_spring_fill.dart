// ────────────────────────────────────────────────────────────────
// AppSpringFill
// Drives a progress bar's first fill: [builder] is given how far along the fill
// is, 0 when the bar first appears up to 1 when it has reached its value (a
// hair past it while the slow spring settles, so a bar should clamp what it
// draws), and draws the bar and the figure beside it from that. The fill waits
// until the bar is on screen: a bar further down a scrolling page (the Rating &
// Reviews card on Course Details) fills when it is scrolled into view, not
// while it is still out of sight. Bars that come into view in the same frame
// fill one after another; with a route that is still opening, the first waits
// a moment for it. A phone set to reduce motion shows them full at once.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:foxora/core/constants/spring_constants.dart';

import 'package:foxora/utils/frame_order.dart';
import 'package:foxora/utils/spring_animation.dart';

// The bars built in the current frame, in the order they were built.
final FrameOrder _fillOrder = FrameOrder();

/// Fills a progress value from empty on a spring when it first appears.
class AppSpringFill extends StatefulWidget {
  /// Calls [builder] with the filling amount.
  const AppSpringFill({required this.builder, super.key});

  static const Duration _screenDelay = Duration(milliseconds: 200);
  static const Duration _stagger = Duration(milliseconds: 130);
  static const int _staggerSteps = 4;

  /// Builds the subtree for the current fill.
  final Widget Function(BuildContext context, double fill) builder;

  @override
  State<AppSpringFill> createState() => _SpringFillState();
}

class _SpringFillState extends State<AppSpringFill>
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
    // Plays once, when the bar is first on screen; the checks read the
    // inherited MediaQuery and route, which initState cannot.
    if (_started) return;
    _started = true;

    if (MediaQuery.disableAnimationsOf(context)) {
      _fill.value = 1;
      return;
    }
    // A bar that is on screen as it is built fills after this wait, in its
    // place in line.
    _watchForView(_delay());
  }

  // How long to wait before filling: the route's opening, then the bar's place
  // among the bars coming into view in the same frame.
  Duration _delay() {
    final opening =
        ModalRoute.of(context)?.animation?.status != AnimationStatus.completed;
    final place = math.min(_fillOrder.next(), AppSpringFill._staggerSteps);
    return (opening ? AppSpringFill._screenDelay : Duration.zero) +
        AppSpringFill._stagger * place;
  }

  // Looks again after every frame until the bar is on screen. A scroll, a tab
  // switch or a route sliding in each produce a frame, and the callback does
  // not ask for one, so a page at rest costs nothing. A bar that was not on
  // screen when it was built works out its wait afresh once it is.
  void _watchForView([Duration? delay]) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!_isInView()) return _watchForView();

      final wait = delay ?? _delay();
      if (wait == Duration.zero) {
        _start();
      } else {
        _wait = Timer(wait, _start);
      }
    });
  }

  // Whether the middle of the bar is inside every scrolling area it sits in. A
  // bar outside any scrolling area is always in view.
  bool _isInView() {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return false;

    final middle = box.localToGlobal(box.size.center(Offset.zero));
    RenderObject? from = box;
    while (true) {
      final viewport = RenderAbstractViewport.maybeOf(from);
      if (viewport is! RenderBox) return true;
      final area = viewport! as RenderBox;
      final visible = area.localToGlobal(Offset.zero) & area.size;
      if (!visible.contains(middle)) return false;
      from = area.parent;
    }
  }

  void _start() {
    if (mounted) unawaited(_fill.springTo(1, SpringConstants.spatialSlow));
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
