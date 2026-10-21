// ────────────────────────────────────────────────────────────────
// AppBottomSheet
// Opens a sheet from the bottom edge, in place of Get.bottomSheet, on springs.
// It rises on a spring instead of a fixed 250ms ease, the dimming behind it
// follows how far it has risen, and a drag down carries the finger's speed
// into the spring that then either closes it or brings it back: past a third
// of its height, or flicked down fast enough, it closes.
//
// Everything a sheet closes with (its close button, the dimming, the back
// button, Get.back) pops the route as before, and the sheet then springs away
// from wherever it is, at the speed it has. The sheet is drawn by its own
// widget, as with Get.bottomSheet(backgroundColor: transparent); this adds no
// background, only a Material for the ink under it. It never rises past its
// resting place, since that would open a gap under it. A phone set to reduce
// motion shows and hides it at once.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/utils/spring_animation.dart';
import 'package:get/get.dart';

/// Opens bottom sheets on springs; the app's replacement for showModalBottomSheet.
abstract final class AppBottomSheet {
  static const double _scrimAlpha = 0.54;
  static const double _closeDragShare = 0.35;
  static const double _closeFlingSpeed = 650;

  static Future<T?> show<T>(Widget sheet) {
    final context = Get.context!;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Get.generalDialog<T>(
      // The host draws the dimming itself, so it can follow a drag, and closes
      // on a tap on it.
      barrierColor: Colors.transparent,
      transitionDuration: reduceMotion
          ? Duration.zero
          : AppDurations.pageTransition,
      pageBuilder: (context, animation, secondaryAnimation) =>
          _SheetHost(routeAnimation: animation, child: sheet),
      transitionBuilder: (context, animation, secondaryAnimation, child) =>
          child,
    );
  }
}

class _SheetHost extends StatefulWidget {
  const _SheetHost({required this.routeAnimation, required this.child});

  final Animation<double> routeAnimation;
  final Widget child;

  @override
  State<_SheetHost> createState() => _SheetHostState();
}

class _SheetHostState extends State<_SheetHost>
    with SingleTickerProviderStateMixin {
  // How far the sheet is down, as a share of its own height: 1 is off the
  // bottom edge, 0 in place. Unbounded: the springs take it a little past 0,
  // which is not drawn.
  late final AnimationController _hidden = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  final GlobalKey _sheetKey = GlobalKey();

  // The speed a drag that closed the sheet let go at, in sheet heights a
  // second, for the spring that takes it away once the route is popped.
  double _closeVelocity = 0;
  bool _started = false;
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_started) return;
    _started = true;

    widget.routeAnimation.addStatusListener(_onRouteStatus);
    if (_reduceMotion) {
      _hidden.value = 0;
    } else {
      unawaited(_hidden.springTo(0, SpringConstants.spatialDefault));
    }
  }

  void _onRouteStatus(AnimationStatus status) {
    if (status != AnimationStatus.reverse) return;
    if (_reduceMotion) {
      _hidden.value = 1;
    } else {
      unawaited(
        _hidden.springTo(
          1,
          SpringConstants.spatialDefault,
          velocity: _closeVelocity,
        ),
      );
    }
  }

  bool get _closing => widget.routeAnimation.status == AnimationStatus.reverse;

  double get _sheetHeight {
    final box = _sheetKey.currentContext?.findRenderObject() as RenderBox?;
    return box == null || !box.hasSize ? 0 : box.size.height;
  }

  void _dragUpdate(DragUpdateDetails details) {
    final height = _sheetHeight;
    if (height == 0 || _closing) return;
    _hidden.value = math.max(0, _hidden.value + details.delta.dy / height);
  }

  void _dragStart(DragStartDetails details) {
    if (!_closing) _hidden.stop();
  }

  void _dragEnd(DragEndDetails details) {
    final height = _sheetHeight;
    if (height == 0 || _closing) return;

    final speed = details.velocity.pixelsPerSecond.dy;
    final velocity = speed / height;
    if (_hidden.value > AppBottomSheet._closeDragShare ||
        speed > AppBottomSheet._closeFlingSpeed) {
      _closeVelocity = velocity;
      Get.back<void>();
    } else if (_reduceMotion) {
      _hidden.value = 0;
    } else {
      unawaited(
        _hidden.springTo(0, SpringConstants.spatialDefault, velocity: velocity),
      );
    }
  }

  @override
  void dispose() {
    widget.routeAnimation.removeStatusListener(_onRouteStatus);
    _hidden.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scrim = Theme.of(context).colorScheme.scrim;

    return Stack(
      children: [
        Positioned.fill(
          child: Semantics(
            button: true,
            label: MaterialLocalizations.of(context).modalBarrierDismissLabel,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: Get.back<void>,
              child: AnimatedBuilder(
                animation: _hidden,
                builder: (context, _) => ColoredBox(
                  color: scrim.withValues(
                    alpha:
                        AppBottomSheet._scrimAlpha *
                        (1 - _hidden.value.clamp(0.0, 1.0)),
                  ),
                ),
              ),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: AnimatedBuilder(
            animation: _hidden,
            // Built once: the sheet itself does not rebuild as it moves.
            // As in Get.bottomSheet, the sheet is given the screen's full
            // width (a sheet whose column shrinks to its content would
            // otherwise shrink with it) and any height it needs.
            child: SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onVerticalDragStart: _dragStart,
                onVerticalDragUpdate: _dragUpdate,
                onVerticalDragEnd: _dragEnd,
                child: Material(
                  key: _sheetKey,
                  type: MaterialType.transparency,
                  child: widget.child,
                ),
              ),
            ),
            builder: (context, child) => FractionalTranslation(
              translation: Offset(0, math.max(0, _hidden.value)),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
