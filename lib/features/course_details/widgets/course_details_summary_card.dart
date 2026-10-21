// ────────────────────────────────────────────────────────────────
// CourseDetailsSummaryCard
// Figma's "Course Container" (radius 20): rating > title > price, the
// description between two hairlines, then the category chip with the Share
// and like buttons. Course Info's version has neither the price nor the like
// button (`hasPrice`, no `favoriteKey`).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_details_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_rating_count_row.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/commons/widgets/favorite_heart_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/favorites_service.dart';
import 'package:foxora/core/data/models/course_details.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class CourseDetailsSummaryCard extends StatelessWidget {
  const CourseDetailsSummaryCard({
    required this.details,
    super.key,
    this.hasPrice = true,
    this.favoriteKey,
  });

  final CourseDetails details;
  final bool hasPrice;

  // What the like button favorites the course by (Course.favoriteKey);
  // without one there is no like button.
  final String? favoriteKey;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppDetailsCard(
      radius: AppRadius.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3Half,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s3Half,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.s3,
                children: [
                  AppRatingCountRow(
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
                AppPriceRow(
                  price: details.price,
                  originalPrice: details.originalPrice,
                  priceStyle: textTheme.labelLarge,
                  originalPriceStyle: textTheme.labelMedium,
                  spacing: AppSpacing.s2,
                ),
            ],
          ),
          const AppHairline(),
          Text(
            details.description,
            style: textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const AppHairline(),
          _Actions(category: details.category, favoriteKey: favoriteKey),
        ],
      ),
    );
  }
}

// The category chip, then the Share and like pills. The row answers taps 44
// high, so the 34 pills' grown tap targets reach past its edges.
class _Actions extends StatelessWidget {
  const _Actions({required this.category, required this.favoriteKey});

  final String category;
  final String? favoriteKey;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final favoriteKey = this.favoriteKey;

    return AppTapTarget(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: AppSpacing.s3,
        children: [
          // A long category on a narrow phone ends in an ellipsis.
          Flexible(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.s3Half,
                  vertical: AppSpacing.s2,
                ),
                child: Text(
                  category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ),
          Row(
            spacing: AppSpacing.s3,
            children: [
              _OutlinedPill(
                onTap: showDemoNotice,
                padding: const EdgeInsetsDirectional.only(
                  start: AppSpacing.s2,
                  end: AppSpacing.s3Half,
                  top: AppSpacing.s2,
                  bottom: AppSpacing.s2,
                ),
                child: Row(
                  spacing: AppSpacing.s2Half,
                  children: [
                    const AppIcon(
                      AppAssets.myCourseShare,
                      size: AppIconSize.s18,
                    ),
                    Text(
                      AppStrings.courseDetailsShare.tr,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              if (favoriteKey != null)
                _OutlinedPill(
                  onTap: () => FavoritesService.instance.toggle(favoriteKey),
                  padding: const EdgeInsetsDirectional.all(
                    AppSpacing.s2,
                  ),
                  child: FavoriteHeartIcon(favoriteKey: favoriteKey),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// The low-surface pill with a 1px outline that the Share and like buttons
// share; it ripples when `onTap` is given. Drawn 34 high, it answers taps
// across 44 (AppTapTarget).
class _OutlinedPill extends StatelessWidget {
  const _OutlinedPill({required this.padding, required this.child, this.onTap});

  final EdgeInsetsGeometry padding;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppRadius.pill);

    return Semantics(
      button: true,
      child: AppTapTarget(
        child: AppSpringPress.builder(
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
              color: AppSpringPress.pressedFill(
                Theme.of(context).colorScheme.surfaceContainerLow,
                pressAmount,
              ),
              borderRadius: borderRadius,
              border: Border.all(color: context.appColors.outlineDim),
            ),
            child: ink,
          ),
        ),
      ),
    );
  }
}
