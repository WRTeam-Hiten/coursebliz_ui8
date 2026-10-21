// ────────────────────────────────────────────────────────────────
// AppScaleDownToWidth
// Lays its child out at least as wide as the space it is offered (so an
// Expanded inside takes the slack) and as wide as it needs beyond that, then
// scales it down uniformly to fit that space — never up.
//
// FittedBox(scaleDown) hides the available width from its child, and the
// usual stand-in, a LayoutBuilder around it, cannot be measured by
// IntrinsicHeight / IntrinsicWidth (it throws in debug and reports 0 in
// release). This reads the width in its own layout, so it can sit inside the
// equal-height strips.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Scales its child down (never up) to fit the available width.
class AppScaleDownToWidth extends SingleChildRenderObjectWidget {
  /// Fits [child] into the width it is given.
  const AppScaleDownToWidth({
    super.key,
    super.child,
    this.alignment = AlignmentDirectional.centerStart,
  });

  /// Where the scaled child sits when it is smaller than the space offered.
  final AlignmentGeometry alignment;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderAppScaleDownToWidth(
      alignment,
      Directionality.maybeOf(context),
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderAppScaleDownToWidth renderObject,
  ) {
    renderObject
      ..alignment = alignment
      ..textDirection = Directionality.maybeOf(context);
  }
}

// The render object behind AppScaleDownToWidth.
class RenderAppScaleDownToWidth extends RenderBox
    with RenderObjectWithChildMixin<RenderBox> {
  RenderAppScaleDownToWidth(this._alignment, this._textDirection);

  AlignmentGeometry _alignment;
  AlignmentGeometry get alignment => _alignment;
  set alignment(AlignmentGeometry value) {
    if (_alignment == value) return;
    _alignment = value;
    markNeedsLayout();
  }

  TextDirection? _textDirection;
  TextDirection? get textDirection => _textDirection;
  set textDirection(TextDirection? value) {
    if (_textDirection == value) return;
    _textDirection = value;
    markNeedsLayout();
  }

  final LayerHandle<TransformLayer> _transformLayer =
      LayerHandle<TransformLayer>();
  double _scale = 1;
  Offset _offset = Offset.zero;

  Matrix4 get _transform =>
      Matrix4.translationValues(_offset.dx, _offset.dy, 0)
        ..multiply(Matrix4.diagonal3Values(_scale, _scale, 1));

  // The child may be as wide as it likes, but never narrower than the space
  // offered.
  BoxConstraints _childConstraints(BoxConstraints constraints) =>
      BoxConstraints(
        minWidth: constraints.hasBoundedWidth ? constraints.maxWidth : 0,
      );

  double _scaleFor(BoxConstraints constraints, Size childSize) =>
      constraints.hasBoundedWidth && childSize.width > constraints.maxWidth
      ? constraints.maxWidth / childSize.width
      : 1;

  @override
  double computeMinIntrinsicWidth(double height) => 0;

  @override
  double computeMaxIntrinsicWidth(double height) =>
      child?.getMaxIntrinsicWidth(height) ?? 0;

  @override
  double computeMinIntrinsicHeight(double width) =>
      child?.getMinIntrinsicHeight(double.infinity) ?? 0;

  @override
  double computeMaxIntrinsicHeight(double width) =>
      child?.getMaxIntrinsicHeight(double.infinity) ?? 0;

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final child = this.child;
    if (child == null) return constraints.smallest;
    final childSize = child.getDryLayout(_childConstraints(constraints));
    return constraints.constrain(childSize * _scaleFor(constraints, childSize));
  }

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(_childConstraints(constraints), parentUsesSize: true);
    _scale = _scaleFor(constraints, child.size);
    final scaledSize = child.size * _scale;
    size = constraints.constrain(scaledSize);
    _offset = _alignment
        .resolve(_textDirection ?? TextDirection.ltr)
        .alongOffset(
          Offset(
            size.width - scaledSize.width,
            size.height - scaledSize.height,
          ),
        );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final child = this.child;
    if (child == null) return;
    _transformLayer.layer = context.pushTransform(
      needsCompositing,
      offset,
      _transform,
      (context, offset) => context.paintChild(child, offset),
      oldLayer: _transformLayer.layer,
    );
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null) return false;
    return result.addWithPaintTransform(
      transform: _transform,
      position: position,
      hitTest: (result, position) => child.hitTest(result, position: position),
    );
  }

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) {
    transform.multiply(_transform);
  }

  @override
  void dispose() {
    _transformLayer.layer = null;
    super.dispose();
  }
}
