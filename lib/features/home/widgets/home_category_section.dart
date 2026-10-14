// ────────────────────────────────────────────────────────────────
// HomeCategorySection
// White panel: "Start your learning" heading > swipeable pages of a 3x2
// category grid (sliding edge to edge) > page-dot indicator that follows the
// page.
//
// The page settles on a lively spring that carries the speed of the flick, the
// pages next to the one in view are a little smaller and fainter and grow to
// full as they come in, and the dots stretch and shrink with the finger rather
// than after it. A phone set to reduce motion keeps the calm snap.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/page_stride_scroll_physics.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/spring_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import '../models/home_category.dart';
import 'home_content_width.dart';
import 'home_icon_drop.dart';
import 'home_section.dart';
import 'home_svg_icon.dart';

class HomeCategorySection extends StatelessWidget {
  const HomeCategorySection({super.key, required this.categories});

  final List<HomeCategory> categories;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      title: LabelKeys.homeCategoryHeading.tr,
      onViewAll: () => Get.toNamed(AppRoutes.allCategories),
      fullBleedChild: true,
      topRadius: ThemeConstants.radius24,
      child: _CategoryPager(categories: categories),
    );
  }
}

// Holds which page is showing. The pages sit side by side in a horizontal
// scroll view that snaps to each page (rather than a PageView) so the section
// takes the height of its tallest page instead of needing a fixed one.
class _CategoryPager extends StatefulWidget {
  const _CategoryPager({required this.categories});

  final List<HomeCategory> categories;

  @override
  State<_CategoryPager> createState() => _CategoryPagerState();
}

class _CategoryPagerState extends State<_CategoryPager> {
  final ScrollController _controller = ScrollController();
  // Where the scroll is, in pages: 1.5 is half way from the second page to the
  // third.
  final ValueNotifier<double> _position = ValueNotifier(0);
  double _stride = 0;
  bool _reduceMotion = false;
  late final _physics = PageStrideScrollPhysics(
    stride: () => _stride,
    snapSpring: () => _reduceMotion ? null : SpringConstants.spatialDefault,
  );

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updatePage);
  }

  @override
  void dispose() {
    _controller.dispose();
    _position.dispose();
    super.dispose();
  }

  void _updatePage() {
    if (!_controller.hasClients) return;
    final position = _controller.position;
    if (_stride <= 0) return;
    // Clamped so a bounce past either end keeps the first or last dot lit.
    final offset = position.pixels.clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    _position.value = offset / _stride;
  }

  // A page plus its gap is one stride, so when that changes (rotation, split
  // screen) the scroll offset is moved to the same page's new start instead of
  // being left between two pages.
  void _keepPageAligned(double stride) {
    final previousStride = _stride;
    _stride = stride;
    if (previousStride == 0 || previousStride == stride) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.hasClients) {
        _controller.jumpTo(_position.value.round() * stride);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    final categories = widget.categories;
    final pages = <List<HomeCategory>>[
      for (
        var start = 0;
        start < categories.length;
        start += HomeConstants.categoriesPerPage
      )
        categories.skip(start).take(HomeConstants.categoriesPerPage).toList(),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing14,
      children: [
        _CategoryGrid(
          pages: pages,
          controller: _controller,
          physics: _physics,
          onStrideChanged: _keepPageAligned,
        ),
        if (pages.length > 1)
          ValueListenableBuilder<double>(
            valueListenable: _position,
            builder: (context, position, _) =>
                _PageIndicator(count: pages.length, position: position),
          ),
      ],
    );
  }
}

// A tile's title can be as narrow as one word (e.g. "Business Management" →
// "Management" alone), and Figma's own 12/12 gap+padding leaves that word
// almost no room to spare on its own 390-wide canvas. On a narrower phone
// the row shrinks below what the longest word needs and Flutter falls back
// to splitting it mid-word ("Managemen" / "t"). So the longest word
// actually in use is measured and the gap/padding are scaled down together
// — never past what that word needs — instead of forcing Figma's exact
// numbers on every screen. When even the smallest gap/padding is not enough
// (a narrow phone at a large text size), the titles stop growing with the
// text size just short of where that word would be split.
class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({
    required this.pages,
    required this.controller,
    required this.physics,
    required this.onStrideChanged,
  });

  final List<List<HomeCategory>> pages;
  final ScrollController controller;
  final ScrollPhysics physics;
  final ValueChanged<double> onStrideChanged;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;
    final direction = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        double longestWordWidth = 0;
        for (final category in pages.expand((page) => page)) {
          for (final word in category.name.split(' ')) {
            final painter = TextPainter(
              text: TextSpan(text: word, style: style),
              textDirection: direction,
              textScaler: textScaler,
            )..layout();
            final width = painter.width;
            painter.dispose();
            if (width > longestWordWidth) longestWordWidth = width;
          }
        }

        // The pages slide across the full width, but each sits in the section's
        // content column: the 16 padding plus, on a tablet, the centering inset.
        final inset =
            ThemeConstants.spacing16 +
            HomeContentWidth.sideInset(context, constraints.maxWidth);
        final pageWidth = constraints.maxWidth - 2 * inset;

        // contentWidth(scale) = rowWidth/columns - scale * (gap*(columns-1)/columns + 2*padding)
        const columns = HomeConstants.categoryColumns;
        const k =
            (HomeConstants.categoryGap * (columns - 1)) / columns +
            2 * HomeConstants.categoryTilePadding;
        final scale =
            ((pageWidth / columns -
                        longestWordWidth -
                        HomeConstants.categoryWordBuffer) /
                    k)
                .clamp(HomeConstants.categoryMinScale, 1.0);
        final gap = HomeConstants.categoryGap * scale;
        final tilePadding = HomeConstants.categoryTilePadding * scale;

        // The widest a title may grow with the text size: where the longest
        // word, with the gap/padding at their smallest, just fits. No limit
        // while that word fits as it is.
        final fontSize = style?.fontSize;
        final userTextFactor = fontSize == null
            ? 1.0
            : textScaler.scale(fontSize) / fontSize;
        final smallestTextWidth =
            pageWidth / columns -
            HomeConstants.categoryMinScale * k -
            HomeConstants.categoryWordBuffer;
        final maxTextFactor = longestWordWidth > smallestTextWidth
            ? userTextFactor * smallestTextWidth / longestWordWidth
            : double.infinity;
        final titleScaler = textScaler.clamp(maxScaleFactor: maxTextFactor);

        // Every tile is as tall as the tallest title needs (two lines in
        // Figma), so a one-line title doesn't make a shorter tile and every
        // row and page comes out the same height.
        final tileTextWidth =
            (pageWidth - gap * (columns - 1)) / columns - 2 * tilePadding;
        double titleHeight = 0;
        for (final category in pages.expand((page) => page)) {
          final painter = TextPainter(
            text: TextSpan(text: category.name, style: style),
            textDirection: direction,
            textScaler: titleScaler,
          )..layout(maxWidth: tileTextWidth);
          final height = painter.height;
          painter.dispose();
          if (height > titleHeight) titleHeight = height;
        }

        // Pages sit one margin apart, so at rest the next page starts exactly
        // at the screen's edge — any less and a sliver of it would show — and
        // a page plus that margin is one stride.
        final stride = pageWidth + inset;
        onStrideChanged(stride);

        return SingleChildScrollView(
          controller: controller,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(horizontal: inset),
          physics: physics.applyTo(
            ScrollConfiguration.of(context).getScrollPhysics(context),
          ),
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: maxTextFactor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: inset,
              children: [
                for (final (index, page) in pages.indexed)
                  SizedBox(
                    width: pageWidth,
                    child: _PageDepth(
                      controller: controller,
                      stride: stride,
                      index: index,
                      child: _CategoryPage(
                        categories: page,
                        gap: gap,
                        tilePadding: tilePadding,
                        titleHeight: titleHeight,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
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
            scale: lerpDouble(1, HomeConstants.categoryFarPageScale, away)!,
            child: child,
          ),
        );
      },
    );
  }
}

// One page: rows of `categoryColumns` tiles. A short last row keeps the
// tiles at their column width instead of stretching them across the row.
class _CategoryPage extends StatelessWidget {
  const _CategoryPage({
    required this.categories,
    required this.gap,
    required this.tilePadding,
    required this.titleHeight,
  });

  final List<HomeCategory> categories;
  final double gap;
  final double tilePadding;
  final double titleHeight;

  @override
  Widget build(BuildContext context) {
    const columns = HomeConstants.categoryColumns;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing12,
      children: [
        for (var start = 0; start < categories.length; start += columns)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: gap,
            children: [
              for (final category in categories.skip(start).take(columns))
                Expanded(
                  child: _CategoryTile(
                    category: category,
                    padding: tilePadding,
                    titleHeight: titleHeight,
                  ),
                ),
              for (var i = categories.length - start; i < columns; i++)
                const Expanded(child: SizedBox.shrink()),
            ],
          ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.category,
    required this.padding,
    required this.titleHeight,
  });

  final HomeCategory category;
  final double padding;
  final double titleHeight;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(ThemeConstants.radius14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            Get.toNamed(AppRoutes.categoryCourses, arguments: category.id),
        child: Padding(
          padding: EdgeInsetsDirectional.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: HomeConstants.categoryTileIconGap,
            children: [
              SizedBox(
                width: double.infinity,
                height: titleHeight,
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              HomeIconDrop(
                child: HomeSvgIcon(
                  category.iconAsset,
                  size: ThemeConstants.iconSize24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's pager: the current page's dot is wide and dark, the others small
// and light. One dot per page. Each dot stretches to its wide form as the
// scroll [position] (in pages) comes up to its page and shrinks as it leaves,
// so a swipe is followed by the dots from the first pixel.
class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.count, required this.position});

  final int count;
  final double position;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: ThemeConstants.spacing6,
      children: [
        for (var page = 0; page < count; page++)
          _Dot(amount: 1 - (position - page).abs().clamp(0.0, 1.0)),
      ],
    );
  }
}

// [amount] is 1 for the page in view and 0 for a page a whole page away.
class _Dot extends StatelessWidget {
  const _Dot({required this.amount});

  final double amount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = Color.lerp(
      colorScheme.surfaceContainerHigh,
      colorScheme.onSurface,
      amount,
    )!;

    return Container(
      width: lerpDouble(
        HomeConstants.dotIdleWidth,
        HomeConstants.dotActiveWidth,
        amount,
      ),
      height: HomeConstants.dotHeight,
      decoration: BoxDecoration(
        color: color.withValues(alpha: HomeConstants.dotAlpha),
        borderRadius: BorderRadius.circular(ThemeConstants.radius16),
      ),
    );
  }
}
