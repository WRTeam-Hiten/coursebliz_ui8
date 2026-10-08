// ────────────────────────────────────────────────────────────────
// SpringPageTransition
// The app's page transition, on the default spatial spring. A page opening
// slides in from the end edge (or, for a bottom-bar tab, fades in) and stops
// dead on arriving; the page under it shrinks a little and dims, then grows and
// brightens again when it is uncovered. Closing is the same move played from
// wherever the page is, with the page leaving on a fresh spring.
//
// Pages share one duration, so the page opening over another and the one
// beneath it keep the same time. A back swipe in progress follows the finger
// one to one, as the platform's does, and takes the spring up again on
// release. A slide mirrors in right-to-left layouts. The transition is a GetX
// CustomTransition, which keeps GetX's iOS back swipe on the page.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../commons/utils/spring_curve.dart';
import '../constants/theme_constants.dart';

class SpringPageTransition extends CustomTransition {
  // A page that slides in.
  SpringPageTransition() : slides = true;

  // A bottom-bar tab: fades in rather than sliding.
  SpringPageTransition.fade() : slides = false;

  final bool slides;

  // How long a page's transition runs: until its spring has settled.
  static Duration get duration => SpringCurve.spatialDefault.duration;

  @override
  Widget buildTransition(
    BuildContext context,
    Curve? curve,
    Alignment? alignment,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _SpringPageTransition(
      slides: slides,
      primary: animation,
      secondary: secondaryAnimation,
      child: child,
    );
  }
}

class _SpringPageTransition extends StatefulWidget {
  const _SpringPageTransition({
    required this.slides,
    required this.primary,
    required this.secondary,
    required this.child,
  });

  final bool slides;
  final Animation<double> primary;
  final Animation<double> secondary;
  final Widget child;

  @override
  State<_SpringPageTransition> createState() => _SpringPageTransitionState();
}

class _SpringPageTransitionState extends State<_SpringPageTransition> {
  late CurvedAnimation _primary = _sprung(widget.primary);
  late CurvedAnimation _secondary = _sprung(widget.secondary);

  CurvedAnimation _sprung(Animation<double> parent) => CurvedAnimation(
    parent: parent,
    curve: SpringCurve.spatialDefault,
    reverseCurve: SpringCurve.spatialDefault.flipped,
  );

  @override
  void didUpdateWidget(_SpringPageTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.primary != oldWidget.primary) {
      _primary.dispose();
      _primary = _sprung(widget.primary);
    }
    if (widget.secondary != oldWidget.secondary) {
      _secondary.dispose();
      _secondary = _sprung(widget.secondary);
    }
  }

  @override
  void dispose() {
    _primary.dispose();
    _secondary.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // A back swipe drags the page with the finger, so its value is used as it
    // is, until the swipe has finished.
    final dragged = Navigator.of(context).userGestureInProgress;
    final curve = dragged ? Curves.linear : SpringCurve.spatialDefault;
    final reverseCurve = dragged ? null : SpringCurve.spatialDefault.flipped;
    for (final animation in [_primary, _secondary]) {
      animation
        ..curve = curve
        ..reverseCurve = reverseCurve;
    }

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final scrim = Theme.of(context).colorScheme.scrim;

    return AnimatedBuilder(
      animation: Listenable.merge([_primary, _secondary]),
      child: widget.child,
      builder: (context, child) {
        final arrival = _primary.value;
        final covered = _secondary.value;

        // Under another page: a little smaller and dimmer.
        Widget page = Transform.scale(
          scale: 1 - (1 - ThemeConstants.pageBehindScale) * covered,
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              child!,
              Positioned.fill(
                child: IgnorePointer(
                  child: Opacity(
                    opacity:
                        ThemeConstants.pageBehindDimAlpha *
                        covered.clamp(0.0, 1.0),
                    child: ColoredBox(color: scrim),
                  ),
                ),
              ),
            ],
          ),
        );

        if (!widget.slides) {
          return Opacity(opacity: arrival.clamp(0.0, 1.0), child: page);
        }

        // Opening: the share of the width still to cross, which never goes
        // below 0, so the page stops dead on arriving instead of overshooting.
        final toGo = math.max(0.0, 1 - arrival);
        return FractionalTranslation(
          translation: Offset(rtl ? -toGo : toGo, 0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: scrim.withValues(
                    alpha: toGo > 0 ? ThemeConstants.pageShadowAlpha : 0,
                  ),
                  offset: Offset(
                    rtl
                        ? ThemeConstants.pageShadowOffset
                        : -ThemeConstants.pageShadowOffset,
                    0,
                  ),
                  blurRadius: ThemeConstants.pageShadowBlur,
                ),
              ],
            ),
            child: page,
          ),
        );
      },
    );
  }
}
