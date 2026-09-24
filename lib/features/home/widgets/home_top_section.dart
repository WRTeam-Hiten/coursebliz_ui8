// ────────────────────────────────────────────────────────────────
// HomeTopSection
// Blue header (avatar, greeting, streak) > hero heading > horizontal
// featured course cards overlapping the header's bottom edge
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/theme/app_color_extension.dart';
import 'home_style.dart';

// Figma: header row is 72 tall (12 + 48 avatar + 12) and the heading block
// is 112 (16 + 60 text + 36), the last 38 of which sit under the cards.
const double _headerHeight = 72;
const double _headingHeight = 112;

// Featured card row geometry (see the LayoutBuilder below for why the card
// width itself is solved for rather than hardcoded).
const double _cardMargin = 16;
const double _cardGap = 16;
const double _cardPeek = 30;

const _featuredCourses = [
  (
    image: 'assets/images/home_featured_1.png',
    titleKey: LabelKeys.homeCourseArtDesign,
    rating: '4.5',
    days: '12',
    students: '12.3k',
    price: '\$49.99',
    originalPrice: '\$99.99',
  ),
  (
    image: 'assets/images/home_featured_2.png',
    titleKey: LabelKeys.homeCourseMarketing,
    rating: '4.5',
    days: '12',
    students: '12.3k',
    price: '\$39.99',
    originalPrice: '\$60.99',
  ),
  (
    image: 'assets/images/home_featured_3.png',
    titleKey: LabelKeys.homeCourseIllustrations,
    rating: '4.5',
    days: '12',
    students: '12.3k',
    price: '\$39.99',
    originalPrice: '\$60.99',
  ),
];

class HomeTopSection extends StatelessWidget {
  const HomeTopSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    // Figma reserves 56 for the status bar; grow it on taller insets.
    final topPadding = math.max(56.0, MediaQuery.paddingOf(context).top);

    return Stack(
      children: [
        // ── Blue background (runs 38 under the featured cards) ──
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: topPadding + _headerHeight + _headingHeight,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(16),
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: topPadding),
            const _Header(),
            // ── Heading ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: SizedBox(
                height: 60,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    LabelKeys.homeHeroTitle.tr,
                    style: HomeTextStyles.headlineSmall.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            // ── Featured courses ──
            // Figma's featured container starts 2 above the heading text's
            // bottom edge, so its 16 top padding lands 14 below the text.
            //
            // Figma fixes the card at 328 on its 390-wide canvas, leaving 30
            // of the next card peeking in at the right edge. A fixed 328
            // only reproduces that peek on a 390-wide screen — on a common
            // 360dp Android width the peek vanishes entirely (328+16+16 >
            // 360). So the card width is solved for instead, from the
            // available width, to keep that same 30px peek on any screen.
            LayoutBuilder(
              builder: (context, constraints) {
                final cardWidth =
                    (constraints.maxWidth - _cardMargin - _cardGap - _cardPeek)
                        .clamp(240.0, 420.0);
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (index, course)
                          in _featuredCourses.indexed) ...[
                        if (index > 0) const SizedBox(width: _cardGap),
                        _FeaturedCourseCard(
                          width: cardWidth,
                          image: course.image,
                          title: course.titleKey.tr,
                          rating: course.rating,
                          days: course.days,
                          students: course.students,
                          price: course.price,
                          originalPrice: course.originalPrice,
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // ── Avatar ──
          Container(
            width: 48,
            height: 48,
            foregroundDecoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.onPrimary),
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.onPrimary,
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/home_avatar.png',
                width: 48,
                height: 48,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // ── Greeting ──
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LabelKeys.homeGreeting.tr,
                  style: HomeTextStyles.labelMedium.copyWith(
                    color: HomeColors.primary70,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  LabelKeys.homeUserName.tr,
                  style: HomeTextStyles.titleMedium.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // ── Streak ──
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const HomeSvgIcon('assets/images/home_streak.svg', size: 18),
                const SizedBox(width: 8),
                Text(
                  '23',
                  style: HomeTextStyles.titleMedium.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedCourseCard extends StatelessWidget {
  const _FeaturedCourseCard({
    required this.width,
    required this.image,
    required this.title,
    required this.rating,
    required this.days,
    required this.students,
    required this.price,
    required this.originalPrice,
  });

  final double width;
  final String image;
  final String title;
  final String rating;
  final String days;
  final String students;
  final String price;
  final String originalPrice;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    final outlineDim = context.appColorExtension.outlineDim;
    final statStyle = HomeTextStyles.labelMedium.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Container(
      width: width,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          // Figma "Shadow - L"
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.04),
            offset: const Offset(0, 8),
            blurRadius: 42,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Figma fixes the header 4 narrower than the card's own content
          // box (24 padding), which is what wraps the title after "|".
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: SizedBox(
              width: width - 28,
              child: Row(
                children: [
                  // ── Thumbnail ──
                  Container(
                    width: 88,
                    height: 88,
                    foregroundDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colorScheme.surface),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // ── Info ──
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: HomeTextStyles.titleSmall.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        _FeaturedStatsRow(
                          rating: rating,
                          duration: LabelKeys.homeDurationDays.trParams({
                            'count': days,
                          }),
                          students: students,
                          statStyle: statStyle,
                          ratingColor: colorScheme.onSurface,
                          dividerColor: outlineDim,
                        ),
                        const SizedBox(height: 12),
                        // ── Price ──
                        Row(
                          children: [
                            Text(
                              price,
                              style: HomeTextStyles.labelLarge.copyWith(
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              originalPrice,
                              style: statStyle.copyWith(
                                decoration: TextDecoration.lineThrough,
                                decorationColor: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(height: 0.5, child: ColoredBox(color: outlineDim)),
          const SizedBox(height: 12),
          // ── Enroll Now ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LabelKeys.homeEnrollNow.tr,
                style: HomeTextStyles.labelLarge.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 10),
              const HomeSvgIcon('assets/images/home_arrow_right.svg', size: 18),
            ],
          ),
        ],
      ),
    );
  }
}

// Figma's rating/duration/students stats row is laid out with fixed 12/11/12
// gaps between its three groups and barely fits within the card's own
// 328-wide Figma canvas. Once the card is narrowed to keep the next card
// peeking in on a phone narrower than Figma's 390 canvas (see the
// LayoutBuilder above `_FeaturedCourseCard`), those fixed gaps no longer
// leave room for the trailing student count, which was rendering as blank
// space. This measures the icons/divider/text that can't shrink, then
// spends whatever's left on the three gaps (scaled down together, floored
// at a legible minimum) so the student count always has room to render.
class _FeaturedStatsRow extends StatelessWidget {
  const _FeaturedStatsRow({
    required this.rating,
    required this.duration,
    required this.students,
    required this.statStyle,
    required this.ratingColor,
    required this.dividerColor,
  });

  final String rating;
  final String duration;
  final String students;
  final TextStyle statStyle;
  final Color ratingColor;
  final Color dividerColor;

  static const List<double> _figmaGaps = [12, 11, 12];
  static const double _minGapTotal = 4 * 3;
  // 3 icons (16 each) + divider (1) + the three tight 4px icon-to-text gaps.
  static const double _fixedIconsAndTightGaps = 16 * 3 + 1 + 4 * 3;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final ratingStyle = statStyle.copyWith(color: ratingColor);
        final textScaler = MediaQuery.textScalerOf(context);
        final direction = Directionality.of(context);
        double measure(String text, TextStyle style) {
          return (TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: direction,
            textScaler: textScaler,
          )..layout()).width;
        }

        final contentWidth =
            _fixedIconsAndTightGaps +
            measure(rating, ratingStyle) +
            measure(duration, statStyle) +
            measure(students, statStyle);
        final figmaGapTotal = _figmaGaps.reduce((a, b) => a + b);
        final gapBudget = (constraints.maxWidth - contentWidth).clamp(
          _minGapTotal,
          figmaGapTotal,
        );
        final scale = gapBudget / figmaGapTotal;
        final gaps = [for (final g in _figmaGaps) g * scale];

        return Row(
          children: [
            const HomeSvgIcon('assets/images/home_star.svg', size: 16),
            const SizedBox(width: 4),
            Text(rating, style: ratingStyle),
            SizedBox(width: gaps[0]),
            SizedBox(
              width: 1,
              height: 16,
              child: ColoredBox(color: dividerColor),
            ),
            SizedBox(width: gaps[1]),
            const HomeSvgIcon('assets/images/home_timer.svg', size: 16),
            const SizedBox(width: 4),
            Text(duration, style: statStyle),
            SizedBox(width: gaps[2]),
            const HomeSvgIcon('assets/images/home_users.svg', size: 16),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                students,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: statStyle,
              ),
            ),
          ],
        );
      },
    );
  }
}
