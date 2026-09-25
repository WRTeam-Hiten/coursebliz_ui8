// ────────────────────────────────────────────────────────────────
// HomeCourseListSection
// Gray panel: "Start your learning" heading > course cards (thumbnail,
// rating/duration/students, price, like + Enroll Now). One column on
// phones, two on tablets.
// ────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import 'home_card.dart';
import 'home_icon_label.dart';
import 'home_price_row.dart';
import 'home_section.dart';
import 'home_svg_icon.dart';
import 'home_thumbnail.dart';

class HomeCourseListSection extends StatelessWidget {
  const HomeCourseListSection({super.key, required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return HomeSection(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      title: LabelKeys.homeCoursesHeading.tr,
      viewAllIcon: AssetsConstants.homeArrowRightDark,
      child: _CourseList(courses: courses),
    );
  }
}

class _CourseList extends StatelessWidget {
  const _CourseList({required this.courses});

  final List<HomeCourse> courses;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
            constraints.maxWidth >= HomeConstants.courseTwoColumnMinWidth
            ? HomeConstants.courseTwoColumns
            : 1;
        final itemWidth =
            (constraints.maxWidth - ThemeConstants.spacing12 * (columns - 1)) /
            columns;

        return Wrap(
          spacing: ThemeConstants.spacing12,
          runSpacing: ThemeConstants.spacing12,
          children: [
            for (final course in courses)
              SizedBox(
                width: itemWidth,
                child: _CourseCard(course: course),
              ),
          ],
        );
      },
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    // The text column has no slack at Figma's 182 (rating + duration +
    // students + their gaps fill it, and "Enroll Now" needs the button's
    // full width). On a phone narrower than Figma's 390 canvas the fixed
    // 140 thumbnail would squeeze that column below what its content needs,
    // so the thumbnail gives up the difference instead — it is exactly 140
    // whenever the card is at least Figma's 358 wide.
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageSize =
            (constraints.maxWidth -
                    2 * ThemeConstants.spacing12 -
                    ThemeConstants.spacing12 -
                    HomeConstants.courseTextColumnWidth)
                .clamp(
                  HomeConstants.courseThumbMinSize,
                  HomeConstants.courseThumbSize,
                );

        return HomeCard(
          child: Row(
            spacing: ThemeConstants.spacing12,
            children: [
              HomeThumbnail(asset: course.imageAsset, size: imageSize),
              Expanded(child: _CourseInfo(course: course)),
            ],
          ),
        );
      },
    );
  }
}

class _CourseInfo extends StatelessWidget {
  const _CourseInfo({required this.course});

  final HomeCourse course;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final statStyle = textTheme.labelMedium?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: ThemeConstants.spacing8,
          children: [
            Text(
              course.title,
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            Row(
              spacing: ThemeConstants.spacing10,
              children: [
                Expanded(
                  child: HomeIconLabel(
                    icon: AssetsConstants.homeStar,
                    label: NumberFormatters.rating(course.rating),
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                HomeIconLabel(
                  icon: AssetsConstants.homeTimer,
                  label: LabelKeys.homeDurationDays.trParams({
                    'count': '${course.durationDays}',
                  }),
                  style: statStyle,
                ),
                HomeIconLabel(
                  icon: AssetsConstants.homeUsers,
                  label: NumberFormatters.compactCount(course.students),
                  style: statStyle,
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: ThemeConstants.spacing8,
          children: [
            HomePriceRow(
              price: course.price,
              originalPrice: course.originalPrice,
              priceStyle: textTheme.bodyMedium,
              originalPriceStyle: textTheme.bodySmall,
            ),
            const _CourseButtons(),
          ],
        ),
      ],
    );
  }
}

class _CourseButtons extends StatelessWidget {
  const _CourseButtons();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        _ButtonSurface(
          color: colorScheme.surfaceContainerLow,
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
          child: const HomeSvgIcon(
            AssetsConstants.homeHeart,
            size: ThemeConstants.iconSize18,
          ),
        ),
        Expanded(
          child: _ButtonSurface(
            color: colorScheme.primaryContainer,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HomeConstants.courseButtonHorizontalPadding,
              vertical: ThemeConstants.spacing12,
            ),
            child: Center(
              child: Text(
                LabelKeys.homeEnrollNow.tr,
                maxLines: 1,
                softWrap: false,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: colorScheme.primary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// Figma's 8-radius filled button shell shared by the like and Enroll Now
// buttons.
class _ButtonSurface extends StatelessWidget {
  const _ButtonSurface({
    required this.color,
    required this.padding,
    required this.child,
  });

  final Color color;
  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(ThemeConstants.radius8),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
