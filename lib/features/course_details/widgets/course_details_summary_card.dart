// ────────────────────────────────────────────────────────────────
// CourseDetailsSummaryCard
// Figma's "Course Container" (radius 20): rating > title > price, the
// description between two hairlines, then the category chip with the Share
// and like buttons. Course Info's version has neither the price nor the like
// button (`hasPrice`, `hasLike`).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/rating_count_row.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_price_row.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/course_details.dart';
import 'course_details_card.dart';

class CourseDetailsSummaryCard extends StatelessWidget {
  const CourseDetailsSummaryCard({
    super.key,
    required this.details,
    this.hasPrice = true,
    this.hasLike = true,
  });

  final CourseDetails details;
  final bool hasPrice;
  final bool hasLike;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CourseDetailsCard(
      radius: ThemeConstants.radius20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing14,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing14,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: ThemeConstants.spacing12,
                children: [
                  RatingCountRow(
                    rating: details.rating,
                    ratingsCount: details.ratingsCount,
                  ),
                  Text(
                    details.title,
                    style: textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              if (hasPrice)
                HomePriceRow(
                  price: details.price,
                  originalPrice: details.originalPrice,
                  priceStyle: textTheme.labelLarge,
                  originalPriceStyle: textTheme.labelMedium,
                  spacing: ThemeConstants.spacing8,
                ),
            ],
          ),
          const Hairline(),
          Text(
            details.description,
            style: textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const Hairline(),
          _Actions(category: details.category, hasLike: hasLike),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.category, required this.hasLike});

  final String category;
  final bool hasLike;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: ThemeConstants.spacing12,
      children: [
        // Scales down rather than overflowing when a long category meets a
        // narrow phone.
        Flexible(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(ThemeConstants.radius8),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: ThemeConstants.spacing14,
                vertical: ThemeConstants.spacing8,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  category,
                  maxLines: 1,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
        ),
        Row(
          spacing: ThemeConstants.spacing12,
          children: [
            _OutlinedPill(
              padding: const EdgeInsetsDirectional.only(
                start: ThemeConstants.spacing8,
                end: ThemeConstants.spacing14,
                top: ThemeConstants.spacing8,
                bottom: ThemeConstants.spacing8,
              ),
              child: Row(
                spacing: ThemeConstants.spacing10,
                children: [
                  const HomeSvgIcon(
                    AssetsConstants.myCourseShare,
                    size: ThemeConstants.iconSize18,
                  ),
                  Text(
                    LabelKeys.courseDetailsShare.tr,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            if (hasLike)
              const _OutlinedPill(
                padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
                child: HomeSvgIcon(
                  AssetsConstants.homeHeart,
                  size: ThemeConstants.iconSize18,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// The low-surface pill with a 1px outline that the Share and like buttons
// share.
class _OutlinedPill extends StatelessWidget {
  const _OutlinedPill({required this.padding, required this.child});

  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
        border: Border.all(color: context.appColorExtension.outlineDim),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
