// ────────────────────────────────────────────────────────────────
// HomeFeaturedCarousel
// Horizontal row of featured course cards, the next one peeking in at the
// edge, overlapping the blue header's bottom edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../utils/number_formatters.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_card.dart';
import 'home_content_width.dart';
import 'home_featured_stats_row.dart';
import 'home_price_row.dart';
import 'home_text_action.dart';
import 'home_thumbnail.dart';

class HomeFeaturedCarousel extends StatelessWidget {
  const HomeFeaturedCarousel({super.key, required this.courses});

  final List<HomeCourse> courses;

  // Figma's featured container starts 2 above the heading text's bottom
  // edge, so its 16 top padding lands 14 below the text.
  static const double _topPadding = ThemeConstants.spacing14;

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
                    ThemeConstants.spacing16 -
                    HomeConstants.featuredCardGap -
                    HomeConstants.featuredCardPeek)
                .clamp(
                  HomeConstants.featuredCardMinWidth,
                  HomeConstants.featuredCardMaxWidth,
                );
        // On tablets the content column is centered; line the first card up
        // with it while the strip itself scrolls edge to edge.
        final contentInset = HomeContentWidth.sideInset(
          context,
          constraints.maxWidth,
        );

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          padding: EdgeInsetsDirectional.fromSTEB(
            contentInset + ThemeConstants.spacing16,
            _topPadding,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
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
  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: width,
      child: HomeCard(
        padding: const EdgeInsetsDirectional.fromSTEB(
          ThemeConstants.spacing12,
          ThemeConstants.spacing12,
          ThemeConstants.spacing12,
          HomeConstants.featuredCardBottomPadding,
        ),
        boxShadow: [
          // Figma "Shadow - L"
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: HomeConstants.featuredShadowAlpha,
            ),
            offset: const Offset(0, HomeConstants.featuredShadowOffsetY),
            blurRadius: HomeConstants.featuredShadowBlur,
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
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
              height: ThemeConstants.hairlineThickness,
              thickness: ThemeConstants.hairlineThickness,
            ),
            HomeTextAction(
              label: LabelKeys.homeEnrollNow.tr,
              icon: AssetsConstants.homeArrowRight,
              onTap: () => Get.toNamed(AppRoutes.checkout, arguments: course),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCourseInfo extends StatelessWidget {
  const _FeaturedCourseInfo({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeThumbnail(
          asset: course.imageAsset,
          size: HomeConstants.featuredThumbSize,
          bordered: true,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: ThemeConstants.spacing6,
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
                    duration: LabelKeys.homeDurationDays.trParams({
                      'count': '${course.durationDays}',
                    }),
                    students: NumberFormatters.compactCount(course.students),
                    statStyle: statStyle,
                    ratingColor: colorScheme.onSurface,
                  ),
                ],
              ),
              HomePriceRow(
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
