// ────────────────────────────────────────────────────────────────
// HomeCourseListSection
// Gray panel: "Start your learning" heading > three course cards
// (thumbnail, rating/duration/students, price, like + Enroll Now)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import 'home_style.dart';

const _courses = [
  (
    image: 'assets/images/home_course_illustrations.png',
    titleKey: LabelKeys.homeCourseIllustrations,
  ),
  (
    image: 'assets/images/home_course_figma.png',
    titleKey: LabelKeys.homeCourseFigma,
  ),
  (
    image: 'assets/images/home_course_logo.png',
    titleKey: LabelKeys.homeCourseLogo,
  ),
];

class HomeCourseListSection extends StatelessWidget {
  const HomeCourseListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return ColoredBox(
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeSectionHeading(
              title: LabelKeys.homeCoursesHeading.tr,
              viewAllIcon: 'assets/images/home_arrow_right_dark.svg',
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < _courses.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _CourseCard(
                image: _courses[i].image,
                title: _courses[i].titleKey.tr,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.image, required this.title});

  final String image;
  final String title;

  static const double _padding = 12;
  static const double _gap = 12;
  static const double _figmaImageSize = 140;
  // Figma's 358-wide card leaves the text column 182 — the width its
  // stats row, price and buttons are laid out to.
  static const double _figmaTextWidth = 182;
  static const double _minImageSize = 64;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    // The text column has no slack at Figma's 182 (rating + duration +
    // students + their gaps fill it, and "Enroll Now" needs the button's
    // full width). On a phone narrower than Figma's 390 canvas the fixed
    // 140 thumbnail would squeeze that column below what its content needs,
    // so the thumbnail gives up the difference instead — it is exactly 140
    // whenever the card is at least Figma's 358 wide.
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageSize =
            (constraints.maxWidth - 2 * _padding - _gap - _figmaTextWidth)
                .clamp(_minImageSize, _figmaImageSize);

        return Container(
          padding: const EdgeInsets.all(_padding),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image,
                  width: imageSize,
                  height: imageSize,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: _gap),
              Expanded(child: _CourseInfo(title: title)),
            ],
          ),
        );
      },
    );
  }
}

class _CourseInfo extends StatelessWidget {
  const _CourseInfo({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    final statStyle = HomeTextStyles.labelMedium.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Title ──
        Text(
          title,
          style: HomeTextStyles.titleSmall.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        // ── Rating / duration / students ──
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  const HomeSvgIcon('assets/images/home_star.svg', size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '4.5',
                    style: HomeTextStyles.labelMedium.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const HomeSvgIcon('assets/images/home_timer.svg', size: 16),
            const SizedBox(width: 4),
            Text(
              LabelKeys.homeDurationDays.trParams({'count': '12'}),
              style: statStyle,
            ),
            const SizedBox(width: 10),
            const HomeSvgIcon('assets/images/home_users.svg', size: 16),
            const SizedBox(width: 4),
            Text('12.3k', style: statStyle),
          ],
        ),
        const SizedBox(height: 12),
        // ── Price ──
        Row(
          children: [
            Text(
              '\$39.99',
              style: HomeTextStyles.bodyMedium.copyWith(
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '\$60.99',
              style: HomeTextStyles.bodySmall.copyWith(
                color: colorScheme.onSurfaceVariant,
                decoration: TextDecoration.lineThrough,
                decorationColor: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // ── Like + Enroll Now ──
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: HomeSvgIcon('assets/images/home_heart.svg', size: 18),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Center(
                    child: Text(
                      LabelKeys.homeEnrollNow.tr,
                      maxLines: 1,
                      softWrap: false,
                      style: HomeTextStyles.labelLarge.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
