// ────────────────────────────────────────────────────────────────
// HomeHorizontalStrip
// Cards in a row that scroll sideways edge to edge (the child of a
// HomeSection with `fullBleedChild`). Figma's containers are 358 wide and
// their cards run on past it, so they scroll. On tablets the content column
// is centered: the first card lines up with it while the strip itself still
// scrolls edge to edge. `equalHeight` stretches every card to the tallest;
// `spacing` is the gap between cards (16 unless a strip, like the category
// filter chips, is drawn tighter).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import 'home_content_width.dart';

class HomeHorizontalStrip extends StatelessWidget {
  const HomeHorizontalStrip({
    super.key,
    required this.children,
    this.equalHeight = false,
    this.spacing = ThemeConstants.spacing16,
  });

  final List<Widget> children;
  final bool equalHeight;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final inset =
            ThemeConstants.spacing16 +
            HomeContentWidth.sideInset(context, constraints.maxWidth);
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
