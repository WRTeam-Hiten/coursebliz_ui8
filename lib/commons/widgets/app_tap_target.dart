// ────────────────────────────────────────────────────────────────
// AppTapTarget
// Makes a small control answer taps across at least 44 × 44 without changing
// its layout or what is drawn: the child keeps its own size, and a tap that
// lands within the larger square around it is handed to the child as if it
// had landed on the child's nearest edge. The square reaches only as far as
// the surrounding layout leaves room (a tap must land inside the parents for
// it to get here), so give a small control some space around it.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Grows [child]'s hit area to at least [minSize] square, centered on it,
/// without changing its layout.
class AppTapTarget extends SingleChildRenderObjectWidget {
  /// Wraps [child]; [minSize] defaults to the 44 accessibility minimum.
  const AppTapTarget({
    required Widget super.child,
    super.key,
    this.minSize = AppTapTarget.minimum,
  });

  /// The accessibility minimum for a tap target.
  static const double minimum = 44;

  /// The side of the smallest square that answers taps.
  final double minSize;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTapTarget(minSize);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _RenderTapTarget).minSize = minSize;
  }
}

class _RenderTapTarget extends RenderProxyBox {
  _RenderTapTarget(this.minSize);

  double minSize;

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    final dx = math.max(0, (minSize - size.width) / 2).toDouble();
    final dy = math.max(0, (minSize - size.height) / 2).toDouble();
    final area = Rect.fromLTRB(-dx, -dy, size.width + dx, size.height + dy);
    if (!area.contains(position)) return false;
    // A tap in the margin reaches the child at its nearest edge.
    final inside = Offset(
      position.dx.clamp(0, size.width).toDouble(),
      position.dy.clamp(0, size.height).toDouble(),
    );
    if (hitTestChildren(result, position: inside)) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return false;
  }
}
