// ────────────────────────────────────────────────────────────────
// CourseDetailsSummaryCard
// Figma's "Course Container" (radius 20): rating > title > price, the
// description between two hairlines, then the category chip with the Share
// and like buttons. Course Info's version has neither the price nor the like
// button (`hasPrice`, no `favoriteKey`).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../commons/widgets/favorite_heart_icon.dart';
import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/rating_count_row.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../favorite_courses/controllers/favorites_controller.dart';
import '../../home/widgets/home_price_row.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/course_details.dart';
import 'course_details_card.dart';

class CourseDetailsSummaryCard extends StatelessWidget {
  const CourseDetailsSummaryCard({
    super.key,
    required this.details,
    this.hasPrice = true,
    this.favoriteKey,
  });

  final CourseDetails details;
  final bool hasPrice;

  // What the like button favorites the course by (HomeCourse.favoriteKey);
  // without one there is no like button.
  final String? favoriteKey;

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
          _Actions(category: details.category, favoriteKey: favoriteKey),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.category, required this.favoriteKey});

  final String category;
  final String? favoriteKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final favoriteKey = this.favoriteKey;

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
              onTap: pressOnly,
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
            if (favoriteKey != null)
              _OutlinedPill(
                onTap: () => FavoritesController.to.toggle(favoriteKey),
                padding: const EdgeInsetsDirectional.all(
                  ThemeConstants.spacing8,
                ),
                child: FavoriteHeartIcon(favoriteKey: favoriteKey),
              ),
          ],
        ),
      ],
    );
  }
}

// The low-surface pill with a 1px outline that the Share and like buttons
// share; it ripples when `onTap` is given.
class _OutlinedPill extends StatelessWidget {
  const _OutlinedPill({required this.padding, required this.child, this.onTap});

  final EdgeInsetsGeometry padding;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(ThemeConstants.radiusPill);

    return SpringPress.builder(
      enabled: onTap != null,
      // The ripple needs a Material of its own above the fill, or it paints
      // under it.
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(padding: padding, child: child),
        ),
      ),
      builder: (context, pressAmount, ink) => DecoratedBox(
        decoration: BoxDecoration(
          color: SpringPress.pressedFill(
            Theme.of(context).colorScheme.surfaceContainerLow,
            pressAmount,
          ),
          borderRadius: borderRadius,
          border: Border.all(color: context.appColorExtension.outlineDim),
        ),
        child: ink,
      ),
    );
  }
}
