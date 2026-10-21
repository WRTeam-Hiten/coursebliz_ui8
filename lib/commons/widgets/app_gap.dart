// ────────────────────────────────────────────────────────────────
// AppGap
// Empty space between two widgets in a Row, Column or Flex, on the spacing
// scale: `const AppGap.s4()` is 16. It reads the direction of the flex it
// sits in at layout, so one gap works in both: it takes its extent along the
// main axis and nothing across it (outside a flex it is a square). Prefer the flex's `spacing:` when every gap in it is
// the same.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A fixed gap along the main axis of the enclosing flex.
class AppGap extends LeafRenderObjectWidget {
  /// A gap of [extent] (prefer a named step).
  const AppGap(this.extent, {super.key});

  /// 2.
  const AppGap.sHalf({super.key}) : extent = AppSpacing.sHalf;

  /// 4.
  const AppGap.s1({super.key}) : extent = AppSpacing.s1;

  /// 6.
  const AppGap.s1Half({super.key}) : extent = AppSpacing.s1Half;

  /// 8.
  const AppGap.s2({super.key}) : extent = AppSpacing.s2;

  /// 10.
  const AppGap.s2Half({super.key}) : extent = AppSpacing.s2Half;

  /// 12.
  const AppGap.s3({super.key}) : extent = AppSpacing.s3;

  /// 14.
  const AppGap.s3Half({super.key}) : extent = AppSpacing.s3Half;

  /// 16.
  const AppGap.s4({super.key}) : extent = AppSpacing.s4;

  /// 20.
  const AppGap.s5({super.key}) : extent = AppSpacing.s5;

  /// 24.
  const AppGap.s6({super.key}) : extent = AppSpacing.s6;

  /// The gap's length along the main axis.
  final double extent;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderGap(extent);

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _RenderGap).extent = extent;
  }
}

class _RenderGap extends RenderBox {
  _RenderGap(this._extent);

  double _extent;

  double get extent => _extent;

  set extent(double value) {
    if (value == _extent) return;
    _extent = value;
    markNeedsLayout();
  }

  Size _sizeFor(BoxConstraints constraints) {
    final parent = this.parent;
    final direction = parent is RenderFlex ? parent.direction : null;
    return constraints.constrain(
      switch (direction) {
        Axis.horizontal => Size(_extent, 0),
        Axis.vertical => Size(0, _extent),
        null => Size.square(_extent),
      },
    );
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) => _sizeFor(constraints);

  @override
  void performLayout() => size = _sizeFor(constraints);
}
