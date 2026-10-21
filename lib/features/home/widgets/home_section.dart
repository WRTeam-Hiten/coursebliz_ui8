// ────────────────────────────────────────────────────────────────
// HomeSection
// Figma's full-width panel every Home section below the header shares:
// background color, 16 padding, a "Category Heading" (title + optional
// "View All", see AppSectionHeader) and 14 of space before the content.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_section_header.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({
    required this.color,
    required this.title,
    required this.child,
    super.key,
    this.showViewAll = true,
    this.viewAllIcon = AppAssets.homeArrowRight,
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
    final heading = AppSectionHeader(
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
              spacing: AppSpacing.s3Half,
              children: [
                AppContentWidth(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: AppSpacing.s4,
                      top: AppSpacing.s4,
                      end: AppSpacing.s4,
                    ),
                    child: heading,
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    bottom: AppSpacing.s4,
                  ),
                  child: child,
                ),
              ],
            )
          : AppContentWidth(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(
                  AppSpacing.s4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.s3Half,
                  children: [heading, child],
                ),
              ),
            ),
    );
  }
}
