// ────────────────────────────────────────────────────────────────
// AppHorizontalStrip
// Cards in a row that scroll sideways edge to edge (the child of a
// HomeSection with `fullBleedChild`). Figma's containers are 358 wide and
// their cards run on past it, so they scroll. On tablets the content column
// is centered: the first card lines up with it while the strip itself still
// scrolls edge to edge. `equalHeight` stretches every card to the tallest;
// `spacing` is the gap between cards (16 unless a strip, like the category
// filter chips, is drawn tighter).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A horizontally scrolling row that lines its first item up with the content column.
class AppHorizontalStrip extends StatelessWidget {
  /// Lays out [children] in a strip.
  const AppHorizontalStrip({
    required this.children,
    super.key,
    this.equalHeight = false,
    this.spacing = AppSpacing.s4,
  });

  /// The items.
  final List<Widget> children;

  /// Whether every item is stretched to the tallest one's height.
  final bool equalHeight;

  /// The gap between items.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final inset =
            AppSpacing.s4 +
            AppContentWidth.sideInset(context, constraints.maxWidth);
        final row = Row(
          crossAxisAlignment: equalHeight
              ? CrossAxisAlignment.stretch
              : CrossAxisAlignment.start,
          spacing: spacing,
          children: children,
        );

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(horizontal: inset),
          child: equalHeight ? IntrinsicHeight(child: row) : row,
        );
      },
    );
  }
}
