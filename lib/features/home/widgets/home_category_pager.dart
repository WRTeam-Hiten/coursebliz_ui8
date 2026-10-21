// ────────────────────────────────────────────────────────────────
// HomeCategoryPager
// The category grid's pages side by side in a horizontal scroll view that
// snaps to each page (rather than a PageView, so the strip takes the height of
// its tallest page instead of needing a fixed one), sliding edge to edge, and
// under them a page dot per page that follows the scroll.
//
// The page settles on a lively spring that carries the speed of the flick, the
// pages next to the one in view are a little smaller and fainter and grow to
// full as they come in, and the dots stretch and shrink with the finger rather
// than after it. A phone set to reduce motion keeps the calm snap.
//
// A name can be as narrow as one word ("Business Management" wraps to
// "Management" alone), and Figma's 12 gap and padding leave that word almost
// no room on its 390 canvas; on a narrower phone the word would be split
// mid-word. So the longest word in use is measured (once per text style, not
// per build) and the gap and padding shrink together, never past what that
// word needs.
//
// Local state: the scroll controller, the scroll position in pages (for the
// dots), whether motion is reduced and the longest word's width.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_page_indicator.dart';
import 'package:foxora/commons/widgets/page_stride_scroll_physics.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/widgets/home_category_page.dart';

class HomeCategoryPager extends StatefulWidget {
  const HomeCategoryPager({required this.categories, super.key});

  final List<HomeCategory> categories;

  @override
  State<HomeCategoryPager> createState() => _HomeCategoryPagerState();
}

class _HomeCategoryPagerState extends State<HomeCategoryPager> {
  final ScrollController _controller = ScrollController();

  // Where the scroll is, in pages: 1.5 is half way from the second page to the
  // third.
  final ValueNotifier<double> _position = ValueNotifier(0);

  late List<List<HomeCategory>> _pages = _split(widget.categories);
  bool _shouldReduceMotion = false;
  double _longestWordWidth = 0;
  double _viewportWidth = 0;

  late final PageStrideScrollPhysics _physics = PageStrideScrollPhysics(
    stride: () => _controller.hasClients
        ? _strideFor(_controller.position.viewportDimension)
        : 0,
    snapSpring: () =>
        _shouldReduceMotion ? null : SpringConstants.spatialDefault,
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updatePosition);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _shouldReduceMotion = MediaQuery.disableAnimationsOf(context);
    _longestWordWidth = _measureLongestWord();
  }

  @override
  void didUpdateWidget(HomeCategoryPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.categories != oldWidget.categories) {
      _pages = _split(widget.categories);
      _longestWordWidth = _measureLongestWord();
    }
  }

  // The width of the widest single word of any category name, as the tiles
  // set it.
  double _measureLongestWord() {
    final style = Theme.of(context).textTheme.labelMedium;
    final direction = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    var longest = 0.0;
    for (final category in widget.categories) {
      for (final word in category.name.split(' ')) {
        final painter = TextPainter(
          text: TextSpan(text: word, style: style),
          textDirection: direction,
          textScaler: textScaler,
        )..layout();
        if (painter.width > longest) longest = painter.width;
        painter.dispose();
      }
    }
    return longest;
  }

  // The share of Figma's gap and padding that leaves the longest word room
  // in a page [pageWidth] wide.
  double _spacingScaleFor(double pageWidth) {
    const columns = HomeConstants.categoryColumns;
    const spacingPerTile =
        HomeConstants.categoryGap * (columns - 1) / columns +
        2 * HomeConstants.categoryTilePadding;
    return ((pageWidth / columns -
                _longestWordWidth -
                HomeConstants.categoryWordBuffer) /
            spacingPerTile)
        .clamp(HomeConstants.categoryMinScale, 1.0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _position.dispose();
    super.dispose();
  }

  static List<List<HomeCategory>> _split(List<HomeCategory> categories) => [
    for (
      var start = 0;
      start < categories.length;
      start += HomeConstants.categoriesPerPage
    )
      categories.skip(start).take(HomeConstants.categoriesPerPage).toList(),
  ];

  // The pages slide across the full width, but each sits in the section's
  // content column: the 16 padding plus, on a tablet, the centering inset.
  double _insetFor(double width) =>
      AppSpacing.s4 + AppContentWidth.sideInset(context, width);

  // Pages sit one inset apart, so at rest the next page starts exactly at the
  // screen's edge, and a page plus that inset is one stride.
  double _strideFor(double width) => width - _insetFor(width);

  void _updatePosition() {
    if (!_controller.hasClients) return;
    final position = _controller.position;
    final stride = _strideFor(position.viewportDimension);
    if (stride <= 0) return;
    // Clamped so a bounce past either end keeps the first or last dot lit.
    final offset = position.pixels.clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    _position.value = offset / stride;
  }

  // When the width changes (rotation, split screen) the stride does too, so
  // the scroll is moved to the same page's new start instead of being left
  // between two pages. The notification comes after layout, where a jump is
  // safe.
  bool _onMetricsChanged(ScrollMetricsNotification notification) {
    if (notification.depth != 0) return false;
    final width = notification.metrics.viewportDimension;
    final previous = _viewportWidth;
    _viewportWidth = width;
    if (previous != 0 && previous != width && _controller.hasClients) {
      _controller.jumpTo(_position.value.round() * _strideFor(width));
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s3Half,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final inset = _insetFor(constraints.maxWidth);
            final pageWidth = constraints.maxWidth - 2 * inset;
            final stride = _strideFor(constraints.maxWidth);
            final spacingScale = _spacingScaleFor(pageWidth);

            return NotificationListener<ScrollMetricsNotification>(
              onNotification: _onMetricsChanged,
              child: SingleChildScrollView(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsetsDirectional.symmetric(horizontal: inset),
                physics: _physics.applyTo(
                  ScrollConfiguration.of(context).getScrollPhysics(context),
                ),
                // Every page as tall as the tallest (see HomeCategoryPage).
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: inset,
                    children: [
                      for (final (index, page) in _pages.indexed)
                        SizedBox(
                          width: pageWidth,
                          child: _PageDepth(
                            controller: _controller,
                            stride: stride,
                            index: index,
                            child: HomeCategoryPage(
                              categories: page,
                              gap: HomeConstants.categoryGap * spacingScale,
                              tilePadding:
                                  HomeConstants.categoryTilePadding *
                                  spacingScale,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        if (_pages.length > 1)
          ValueListenableBuilder<double>(
            valueListenable: _position,
            builder: (context, position, _) => AppPageIndicator.dots(
              count: _pages.length,
              position: position,
              tone: AppPageIndicatorTone.neutralHigh,
            ),
          ),
      ],
    );
  }
}

// Shrinks and fades page [index] by how far it is from the page in view, so a
// page eases to full size as it slides in and the one leaving eases away. It
// follows the scroll itself, so it moves with the finger and with the settle.
class _PageDepth extends StatelessWidget {
  const _PageDepth({
    required this.controller,
    required this.stride,
    required this.index,
    required this.child,
  });

  final ScrollController controller;
  final double stride;
  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      child: child,
      builder: (context, child) {
        final position = controller.hasClients && stride > 0
            ? controller.offset / stride
            : 0.0;
        final away = (position - index).abs().clamp(0.0, 1.0);

        return Opacity(
          opacity: lerpDouble(1, HomeConstants.categoryFarPageOpacity, away)!,
          child: Transform.scale(
            scale: lerpDouble(1, HomeConstants.categoryFarPageScale, away),
            child: child,
          ),
        );
      },
    );
  }
}
