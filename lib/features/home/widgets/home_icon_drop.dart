// ────────────────────────────────────────────────────────────────
// HomeIconDrop
// The category icons drop onto their tiles and bounce each time Home comes
// into view: when it is first built (the app opening), when its tab is shown
// again after another tab (see TabArrival) and when the page that was covering
// it leaves (back from a course).
//
// HomeIconDropHost sits above Home's list and owns the one animation, so the
// category section being scrolled away and built again does not play it a
// second time. HomeIconDrop wraps an icon and follows that animation; without
// a host it just shows the icon. A phone set to reduce motion shows the icons
// at rest.
//
// The drop is driven by its own clock, which moves the fall on by at most
// `categoryIconDropMaxStep` per frame. Home's first frames are the heaviest
// (images decode, icons parse), and on a slow phone or browser one of them can
// take longer than the whole fall: a clock that follows the wall would carry
// the drop straight past, so the icons would just appear at rest. This one
// plays every part of it, in slow motion if it has to.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../commons/widgets/tab_arrival.dart';
import '../constants/home_constants.dart';

class HomeIconDropHost extends StatefulWidget {
  const HomeIconDropHost({super.key, required this.child});

  final Widget child;

  @override
  State<HomeIconDropHost> createState() => _HomeIconDropHostState();
}

class _HomeIconDropHostState extends State<HomeIconDropHost>
    with SingleTickerProviderStateMixin, TabArrivalListener<HomeIconDropHost> {
  // Seconds into the fall. Negative while the icons wait to start (unseen above
  // their tiles, so they are not shown at rest before the first drop), and the
  // length of the whole drop once they are at rest.
  final ValueNotifier<double> _elapsed = ValueNotifier<double>(0);
  late final Ticker _clock = createTicker(_onTick);
  Duration _lastTick = Duration.zero;
  Animation<double>? _cover;
  bool _started = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) _settle();
    if (_started) return;
    _started = true;

    // The page covering Home runs this animation forward as it opens and back
    // to the start as it leaves, which is what Home needs to know.
    _cover = ModalRoute.of(context)?.secondaryAnimation
      ?..addStatusListener(_onCoverStatus);
    if (!_reduceMotion) _dropAfterDelay();
  }

  // Home's tab is shown again after another one: the icons drop again.
  @override
  void onTabArrival() {
    if (!_reduceMotion) _dropAfterDelay();
  }

  void _onCoverStatus(AnimationStatus status) {
    if (_reduceMotion) return;
    switch (status) {
      // The page over Home starts to leave (a button, or a back swipe let go).
      case AnimationStatus.reverse:
        _dropAfterDelay();
      // A page opens over Home, or a back swipe starts or is taken back: no
      // drop for it, and nothing half done to come back to.
      case AnimationStatus.forward:
        _settle();
      case AnimationStatus.dismissed:
      case AnimationStatus.completed:
        break;
    }
  }

  // The icons are put out of sight, wait, then fall.
  void _dropAfterDelay() {
    _clock.stop();
    _lastTick = Duration.zero;
    _elapsed.value =
        -HomeConstants.categoryIconDropDelay.inMicroseconds /
        Duration.microsecondsPerSecond;
    _clock.start();
  }

  // The icons sit on their tiles, with nothing half done.
  void _settle() {
    _clock.stop();
    _elapsed.value = HomeConstants.categoryIconDrop.seconds;
  }

  void _onTick(Duration elapsed) {
    final drop = HomeConstants.categoryIconDrop;
    var step =
        (elapsed - _lastTick).inMicroseconds / Duration.microsecondsPerSecond;
    _lastTick = elapsed;

    var next = _elapsed.value;
    if (next < 0) {
      // Still waiting: a long frame ends the wait, but never skips the first
      // frame of the fall.
      next = math.min(next + step, 0);
    } else {
      step = math.min(
        step,
        HomeConstants.categoryIconDropMaxStep.inMicroseconds /
            Duration.microsecondsPerSecond,
      );
      next += step;
    }

    if (next >= drop.seconds) {
      _settle();
      return;
    }
    _elapsed.value = next;
  }

  @override
  void dispose() {
    _cover?.removeStatusListener(_onCoverStatus);
    _clock.dispose();
    _elapsed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _HomeIconDropScope(elapsed: _elapsed, child: widget.child);
  }
}

// Hands the host's animation to the icons below it.
class _HomeIconDropScope extends InheritedWidget {
  const _HomeIconDropScope({required this.elapsed, required super.child});

  final ValueListenable<double> elapsed;

  static ValueListenable<double>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_HomeIconDropScope>()?.elapsed;

  // The clock is one object for the host's life, so nothing is told when it
  // moves; each icon listens to it itself.
  @override
  bool updateShouldNotify(_HomeIconDropScope oldWidget) =>
      elapsed != oldWidget.elapsed;
}

class HomeIconDrop extends StatelessWidget {
  const HomeIconDrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final elapsed = _HomeIconDropScope.maybeOf(context);
    if (elapsed == null) return child;

    final drop = HomeConstants.categoryIconDrop;
    return ValueListenableBuilder<double>(
      valueListenable: elapsed,
      child: child,
      builder: (context, seconds, child) {
        // Before the fall starts the icon is still out of sight above its tile.
        final frame = drop.at(math.max(seconds, 0));
        // Squashed from the bottom, so it flattens against the tile.
        return Opacity(
          opacity: frame.opacity,
          child: Transform.translate(
            offset: Offset(0, frame.dy),
            child: Transform.scale(
              scaleX: frame.scaleX,
              scaleY: frame.scaleY,
              alignment: Alignment.bottomCenter,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
