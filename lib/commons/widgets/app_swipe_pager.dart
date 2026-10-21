// ────────────────────────────────────────────────────────────────
// AppSwipePager
// Pages that sit side by side, edge to edge, and slide one swipe at a time,
// with an indicator under them built from where the swipe is (in pages: 1.5 is
// half way from the second page to the third), so it can follow the finger.
//
// The pager is as tall as its tallest page and keeps that height whichever page
// is in view, so the content under it never moves as pages swap; a shorter
// page sits at the top. The page lets go on a spring that carries the speed of
// the flick, and the pages next to the one in view are fainter. A phone set to
// reduce motion snaps to the page without the spring.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:foxora/core/constants/spring_constants.dart';

import 'package:foxora/utils/spring_animation.dart';

/// Pages that swipe with a fade, edge resistance and a flick.
class AppSwipePager extends StatefulWidget {
  /// Shows [pages] one at a time.
  const AppSwipePager({
    required this.pages,
    required this.indicatorBuilder,
    super.key,
  });

  static const double _farPageOpacity = 0.35;
  static const double _edgeResistance = 0.35;
  static const double _flickPages = 0.5;

  /// The pages.
  final List<Widget> pages;

  /// Built under the pages with where the swipe is, in pages.
  final Widget Function(BuildContext context, double position) indicatorBuilder;

  @override
  State<AppSwipePager> createState() => _SwipePagerState();
}

class _SwipePagerState extends State<AppSwipePager>
    with SingleTickerProviderStateMixin {
  // Where the swipe is, in pages. Unbounded: the spring may take it a little
  // past the first or last page before it settles.
  late final AnimationController _position = AnimationController.unbounded(
    vsync: this,
  );

  int get _lastPage => widget.pages.length - 1;

  // Which way a later page sits: to the right, or to the left in right-to-left.
  double get _direction =>
      Directionality.of(context) == TextDirection.rtl ? -1 : 1;

  @override
  void didUpdateWidget(AppSwipePager oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_position.value > _lastPage) _position.value = _lastPage.toDouble();
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  void _onDragStart(DragStartDetails details) => _position.stop();

  void _onDragUpdate(DragUpdateDetails details) {
    final width = context.size?.width ?? 0;
    if (width <= 0) return;

    var change = -(details.primaryDelta ?? 0) * _direction / width;
    final next = _position.value + change;
    if (next < 0 || next > _lastPage) {
      change *= AppSwipePager._edgeResistance;
    }
    _position.value += change;
  }

  void _onDragEnd(DragEndDetails details) {
    final width = context.size?.width ?? 0;
    if (width <= 0) return;

    final pixelsPerSecond = details.velocity.pixelsPerSecond.dx;
    final velocity = -pixelsPerSecond * _direction / width;
    var page = _position.value;
    if (pixelsPerSecond.abs() > kMinFlingVelocity) {
      page += velocity.sign * AppSwipePager._flickPages;
    }
    _settleOn(page.round().clamp(0, _lastPage), velocity);
  }

  void _onDragCancel() =>
      _settleOn(_position.value.round().clamp(0, _lastPage), 0);

  void _settleOn(int page, double velocity) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _position.value = page.toDouble();
    } else {
      unawaited(
        _position.springTo(
          page.toDouble(),
          SpringConstants.spatialDefault,
          velocity: velocity,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final swipes = widget.pages.length > 1;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragStart: swipes ? _onDragStart : null,
      onHorizontalDragUpdate: swipes ? _onDragUpdate : null,
      onHorizontalDragEnd: swipes ? _onDragEnd : null,
      onHorizontalDragCancel: swipes ? _onDragCancel : null,
      child: AnimatedBuilder(
        animation: _position,
        builder: (context, _) {
          final position = _position.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SwipePages(
                position: position,
                textDirection: Directionality.of(context),
                children: [
                  for (final (index, page) in widget.pages.indexed)
                    Opacity(
                      opacity: lerpDouble(
                        1,
                        AppSwipePager._farPageOpacity,
                        (position - index).abs().clamp(0.0, 1.0),
                      )!,
                      child: page,
                    ),
                ],
              ),
              widget.indicatorBuilder(context, position),
            ],
          );
        },
      ),
    );
  }
}

// The pages in a row, slid by `position` pages, clipped to the pager's width
// and as tall as the tallest page.
class _SwipePages extends MultiChildRenderObjectWidget {
  const _SwipePages({
    required this.position,
    required this.textDirection,
    required super.children,
  });

  final double position;
  final TextDirection textDirection;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderSwipePages(position, textDirection);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderSwipePages renderObject,
  ) {
    renderObject
      ..position = position
      ..textDirection = textDirection;
  }
}

// Where the page sits in the row.
class _PageParentData extends ContainerBoxParentData<RenderBox> {}

class _RenderSwipePages extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _PageParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _PageParentData> {
  _RenderSwipePages(this._position, this._textDirection);

  double _position;
  double get position => _position;
  set position(double value) {
    if (_position == value) return;
    _position = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  TextDirection get textDirection => _textDirection;
  set textDirection(TextDirection value) {
    if (_textDirection == value) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _PageParentData) {
      child.parentData = _PageParentData();
    }
  }

  // Every page is as wide as the pager and as tall as it needs.
  BoxConstraints _pageConstraints(BoxConstraints constraints) =>
      BoxConstraints.tightFor(width: constraints.maxWidth);

  double _tallest(Iterable<double> heights) => heights.fold(0, math.max);

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final pageConstraints = _pageConstraints(constraints);
    final heights = [
      for (var child = firstChild; child != null; child = childAfter(child))
        child.getDryLayout(pageConstraints).height,
    ];
    return constraints.constrain(Size(constraints.maxWidth, _tallest(heights)));
  }

  @override
  void performLayout() {
    final pageConstraints = _pageConstraints(constraints);
    var tallest = 0.0;
    for (var child = firstChild; child != null; child = childAfter(child)) {
      child.layout(pageConstraints, parentUsesSize: true);
      tallest = math.max(tallest, child.size.height);
    }
    size = constraints.constrain(Size(constraints.maxWidth, tallest));

    // Page n sits n pages along, less how far the swipe has gone; a later page
    // is to the left in right-to-left.
    final along = _textDirection == TextDirection.rtl
        ? -size.width
        : size.width;
    var index = 0;
    for (var child = firstChild; child != null; child = childAfter(child)) {
      (child.parentData! as _PageParentData).offset = Offset(
        (index++ - _position) * along,
        0,
      );
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    context.pushClipRect(needsCompositing, offset, Offset.zero & size, (
      context,
      offset,
    ) {
      for (var child = firstChild; child != null; child = childAfter(child)) {
        final parentData = child.parentData! as _PageParentData;
        // A page a whole page away is out of the clip, so it is not painted.
        if (parentData.offset.dx.abs() >= size.width) continue;
        context.paintChild(child, parentData.offset + offset);
      }
    });
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
