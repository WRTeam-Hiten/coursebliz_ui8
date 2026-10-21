// ────────────────────────────────────────────────────────────────
// AppSpringTabIndicator
// The one highlight of a tab strip, sliding from the tab it was on to the tab
// that is selected now. Its two edges move on their own springs: the edge
// leading the way is the quick, bouncy one and the edge behind it the calmer
// one, so the highlight stretches out towards the new tab and then catches up,
// and the leading edge goes a little past before it settles.
//
// It fills the area the tabs share (put it under them in a Stack, with the
// tabs on top), which `count` equal tabs divide along [axis]. [child] is what
// is drawn in the highlight's rectangle. A phone set to reduce motion moves it
// without the slide.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/utils/spring_animation.dart';

/// A selection indicator that springs between equal tabs.
class AppSpringTabIndicator extends StatefulWidget {
  /// Places [child] over tab [index] of [count].
  const AppSpringTabIndicator({
    required this.count,
    required this.index,
    required this.child,
    super.key,
    this.axis = Axis.horizontal,
  });

  /// How many tabs there are.
  final int count;

  /// The selected tab.
  final int index;

  /// The direction the tabs run in.
  final Axis axis;

  /// The indicator.
  final Widget child;

  @override
  State<AppSpringTabIndicator> createState() => _SpringTabIndicatorState();
}

class _SpringTabIndicatorState extends State<AppSpringTabIndicator>
    with TickerProviderStateMixin {
  // The highlight's two edges, in tabs from the start of the strip. Unbounded:
  // the leading edge's spring carries it a little past its tab.
  late final AnimationController _start = AnimationController.unbounded(
    vsync: this,
    value: widget.index.toDouble(),
  );
  late final AnimationController _end = AnimationController.unbounded(
    vsync: this,
    value: widget.index + 1.0,
  );

  @override
  void didUpdateWidget(AppSpringTabIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.index == oldWidget.index) return;

    final target = widget.index.toDouble();
    if (MediaQuery.disableAnimationsOf(context)) {
      _start.value = target;
      _end.value = target + 1;
      return;
    }

    // The edge on the side the highlight is heading for leads.
    final forward = widget.index > oldWidget.index;
    unawaited(
      _end.springTo(
        target + 1,
        forward ? SpringConstants.spatialFast : SpringConstants.spatialDefault,
      ),
    );
    unawaited(
      _start.springTo(
        target,
        forward ? SpringConstants.spatialDefault : SpringConstants.spatialFast,
      ),
    );
  }

  @override
  void dispose() {
    _start.dispose();
    _end.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = widget.axis == Axis.horizontal;
        final extent = horizontal
            ? constraints.maxWidth
            : constraints.maxHeight;
        final tab = extent / widget.count;

        return AnimatedBuilder(
          animation: Listenable.merge([_start, _end]),
          child: widget.child,
          builder: (context, child) {
            final offset = _start.value * tab;
            final length = math.max<double>(
              0,
              (_end.value - _start.value) * tab,
            );

            return Stack(
              children: [
                if (horizontal)
                  PositionedDirectional(
                    start: offset,
                    width: length,
                    top: 0,
                    bottom: 0,
                    child: child!,
                  )
                else
                  Positioned(
                    top: offset,
                    height: length,
                    left: 0,
                    right: 0,
                    child: child!,
                  ),
              ],
            );
          },
        );
      },
    );
  }
}
