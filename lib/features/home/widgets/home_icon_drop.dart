// ────────────────────────────────────────────────────────────────
// HomeIconDrop
// The category icons drop onto their tiles and bounce each time Home comes
// into view: when it is first built (the app opening, a tab switch) and when
// the page that was covering it leaves (back from a course).
//
// HomeIconDropHost sits above Home's list and owns the one animation, so the
// category section being scrolled away and built again does not play it a
// second time. HomeIconDrop wraps an icon and follows that animation; without
// a host it just shows the icon. A phone set to reduce motion shows the icons
// at rest.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';

import '../constants/home_constants.dart';

class HomeIconDropHost extends StatefulWidget {
  const HomeIconDropHost({super.key, required this.child});

  final Widget child;

  @override
  State<HomeIconDropHost> createState() => _HomeIconDropHostState();
}

class _HomeIconDropHostState extends State<HomeIconDropHost>
    with SingleTickerProviderStateMixin {
  // 0 is the start of the fall, with the icons still unseen above their tiles
  // (so they are not shown at rest before the first drop) and 1 is at rest.
  late final AnimationController _drop = AnimationController(
    vsync: this,
    duration: HomeConstants.categoryIconDrop.duration,
  );
  Animation<double>? _cover;
  Timer? _wait;
  bool _started = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) {
      _wait?.cancel();
      _drop.value = 1;
    }
    if (_started) return;
    _started = true;

    // The page covering Home runs this animation forward as it opens and back
    // to the start as it leaves, which is what Home needs to know.
    _cover = ModalRoute.of(context)?.secondaryAnimation
      ?..addStatusListener(_onCoverStatus);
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
        _wait?.cancel();
        _drop.value = 1;
      case AnimationStatus.dismissed:
      case AnimationStatus.completed:
        break;
    }
  }

  void _dropAfterDelay() {
    _wait?.cancel();
    _drop.value = 0;
    _wait = Timer(HomeConstants.categoryIconDropDelay, () {
      if (mounted) _drop.forward(from: 0);
    });
  }

  @override
  void dispose() {
    _wait?.cancel();
    _cover?.removeStatusListener(_onCoverStatus);
    _drop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _HomeIconDropScope(animation: _drop, child: widget.child);
  }
}

// Hands the host's animation to the icons below it.
class _HomeIconDropScope extends InheritedWidget {
  const _HomeIconDropScope({required this.animation, required super.child});

  final Animation<double> animation;

  static Animation<double>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_HomeIconDropScope>()?.animation;

  // The animation is one object for the host's life, so nothing is told when
  // it moves; each icon listens to it itself.
  @override
  bool updateShouldNotify(_HomeIconDropScope oldWidget) =>
      animation != oldWidget.animation;
}

class HomeIconDrop extends StatelessWidget {
  const HomeIconDrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final animation = _HomeIconDropScope.maybeOf(context);
    if (animation == null) return child;

    final drop = HomeConstants.categoryIconDrop;
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final frame = drop.at(animation.value * drop.seconds);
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
