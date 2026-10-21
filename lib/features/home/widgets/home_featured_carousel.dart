// ────────────────────────────────────────────────────────────────
// HomeFeaturedCarousel
// Horizontal row of featured course cards, the next one peeking in at the
// edge, overlapping the blue header's bottom edge. Enroll Now opens
// Checkout for the card's course. A Row in a horizontal scroll view (not a
// lazy list) so the strip takes the height of its tallest card.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_price_row.dart';
import 'package:foxora/commons/widgets/app_text_action.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/widgets/home_featured_stats_row.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class HomeFeaturedCarousel extends StatelessWidget {
  const HomeFeaturedCarousel({required this.courses, super.key});

  final List<Course> courses;

  // Figma's featured container starts 2 above the heading text's bottom
  // edge, so its 16 top padding lands 14 below the text.
  static const double _topPadding = AppSpacing.s3Half;

  @override
  Widget build(BuildContext context) {
    // Figma fixes the card at 328 on its 390-wide canvas, leaving 30 of the
    // next card peeking in at the right edge. A fixed 328 only reproduces
    // that peek on a 390-wide screen — on a common 360dp Android width the
    // peek vanishes entirely (328 + 16 + 16 > 360). So the card width is
    // solved for from the available width to keep the same peek anywhere.
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth =
            (constraints.maxWidth -
                    AppSpacing.s4 -
                    HomeConstants.featuredCardGap -
                    HomeConstants.featuredCardPeek)
                .clamp(
                  HomeConstants.featuredCardMinWidth,
                  HomeConstants.featuredCardMaxWidth,
                );
        // On tablets the content column is centered; line the first card up
        // with it while the strip itself scrolls edge to edge.
        final contentInset = AppContentWidth.sideInset(
          context,
          constraints.maxWidth,
        );

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          padding: EdgeInsetsDirectional.fromSTEB(
            contentInset + AppSpacing.s4,
            _topPadding,
            AppSpacing.s4,
            AppSpacing.s4,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: HomeConstants.featuredCardGap,
            children: [
              for (final course in courses)
                _FeaturedCourseCard(width: cardWidth, course: course),
            ],
          ),
        );
      },
    );
  }
}

class _FeaturedCourseCard extends StatelessWidget {
  const _FeaturedCourseCard({required this.width, required this.course});

  final double width;
  final Course course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: width,
      child: AppCard(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.s3,
          AppSpacing.s3,
          AppSpacing.s3,
          HomeConstants.featuredCardBottomPadding,
        ),
        boxShadow: AppShadows.soft(colorScheme),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            // Figma fixes the header 4 narrower than the card's own content
            // box (24 padding), which is what wraps the title after "|".
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SizedBox(
                width: width - HomeConstants.featuredCardHeaderInset,
                child: _FeaturedCourseInfo(course: course),
              ),
            ),
            const Divider(
              height: AppStroke.hairline,
              thickness: AppStroke.hairline,
            ),
            AppTextAction(
              label: AppStrings.homeEnrollNow.tr,
              icon: AppAssets.homeArrowRight,
              onTap: () => AppNavigator.openCheckout(course),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCourseInfo extends StatelessWidget {
  const _FeaturedCourseInfo({required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Row(
      spacing: AppSpacing.s3,
      children: [
        AppThumbnail.bordered(
          asset: course.imageAsset,
          size: HomeConstants.featuredThumbSize,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s3,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s1Half,
                children: [
                  Text(
                    course.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  HomeFeaturedStatsRow(
                    rating: NumberFormatters.rating(course.rating),
                    duration: AppStrings.homeDurationDays.trParams({
                      'count': '${course.durationDays}',
                    }),
                    students: NumberFormatters.compactCount(course.students),
                    statStyle: statStyle,
                    ratingColor: colorScheme.onSurface,
                  ),
                ],
              ),
              AppPriceRow(
                price: course.price,
                originalPrice: course.originalPrice,
                priceStyle: textTheme.labelLarge,
                originalPriceStyle: textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
