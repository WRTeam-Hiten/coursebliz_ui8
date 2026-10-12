// ────────────────────────────────────────────────────────────────
// HomeSection
// Figma's full-width panel every Home section below the header shares:
// background color, 16 padding, a "Category Heading" (title + optional
// "View All", see HomeSectionHeading) and 14 of space before the content.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import 'home_content_width.dart';
import 'home_section_heading.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    super.key,
    required this.color,
    required this.title,
    required this.child,
    this.showViewAll = true,
    this.viewAllIcon = AssetsConstants.homeArrowRight,
    this.onViewAll,
    this.fullBleedChild = false,
    this.topRadius = 0,
  });

  final Color color;
  final String title;
  final Widget child;
  final bool showViewAll;

  // Figma draws the arrow in the brand color on some sections and in plain
  // on-surface on others.
  final String viewAllIcon;
  final VoidCallback? onViewAll;

  // For a child that scrolls edge to edge (a horizontal strip): it gets the
  // section's full width and insets itself, while the heading keeps the 16
  // padding.
  final bool fullBleedChild;

  // Rounds the panel's two top corners, for the first panel under the header
  // (Figma clips the whole body of the page to a 24 radius, so the page behind
  // shows in those corners). Nothing inside sits that close to a corner, so
  // the panel is rounded without being clipped.
  final double topRadius;

  @override
  Widget build(BuildContext context) {
    final heading = HomeSectionHeading(
      title: title,
      showViewAll: showViewAll,
      viewAllIcon: viewAllIcon,
      onViewAll: onViewAll,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.vertical(top: Radius.circular(topRadius)),
      ),
      child: fullBleedChild
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing14,
              children: [
                HomeContentWidth(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: ThemeConstants.spacing16,
                      top: ThemeConstants.spacing16,
                      end: ThemeConstants.spacing16,
                    ),
                    child: heading,
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: ThemeConstants.spacing16,
                  ),
                  child: child,
                ),
              ],
            )
          : HomeContentWidth(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(
                  ThemeConstants.spacing16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: ThemeConstants.spacing14,
                  children: [heading, child],
                ),
              ),
            ),
    );
  }
}
