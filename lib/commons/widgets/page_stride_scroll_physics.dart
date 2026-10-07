// ────────────────────────────────────────────────────────────────
// PageStrideScrollPhysics
// PageScrollPhysics, but one page is `stride` wide instead of the viewport's
// width — for pages that sit a gap apart, so a page plus its gap is one stride.
// The stride is read through a getter, not copied in: a scroll position keeps
// the physics it was created with until the physics' type changes, so a
// copied number would go stale when the layout width does.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';

class PageStrideScrollPhysics extends ScrollPhysics {
  const PageStrideScrollPhysics({required this.stride, super.parent});

  final ValueGetter<double> stride;

  @override
  PageStrideScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return PageStrideScrollPhysics(
      stride: stride,
      parent: buildParent(ancestor),
    );
  }

  // Same rule as PageScrollPhysics: a fling moves half a page on, then the
  // nearest page wins.
  double _targetPixels(ScrollMetrics position, Tolerance tolerance, double v) {
    final stride = this.stride();
    var page = position.pixels / stride;
    if (v < -tolerance.velocity) {
      page -= 0.5;
    } else if (v > tolerance.velocity) {
      page += 0.5;
    }
    return page.roundToDouble() * stride;
  }

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    // Out of range: the parent's ballistics bring it back.
    if ((velocity <= 0 && position.pixels <= position.minScrollExtent) ||
        (velocity >= 0 && position.pixels >= position.maxScrollExtent)) {
      return super.createBallisticSimulation(position, velocity);
    }
    final tolerance = toleranceFor(position);
    final target = _targetPixels(position, tolerance, velocity);
    if (target == position.pixels) return null;
    return ScrollSpringSimulation(
      spring,
      position.pixels,
      target,
      velocity,
      tolerance: tolerance,
    );
  }

  @override
  bool get allowImplicitScrolling => false;
}
