// ────────────────────────────────────────────────────────────────
// RatingsReviewsRateCard
// Figma's "Rate Instructor Container": a flat white radius-16 card with the
// instructor's photo, name and role, the five rating stars (three picked, as
// drawn), the comment box and the black Submit pill. Display only, as in
// Figma — the stars and Submit take no taps yet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/models/home_instructor.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/ratings_reviews_constants.dart';

class RatingsReviewsRateCard extends StatelessWidget {
  const RatingsReviewsRateCard({super.key, required this.instructor});

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return HomeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          _InstructorInfo(instructor: instructor),
          const _StarPicker(),
          const _CommentField(),
          CourseDetailsPill(
            label: LabelKeys.ratingsReviewsSubmit.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
          ),
        ],
      ),
    );
  }
}

class _InstructorInfo extends StatelessWidget {
  const _InstructorInfo({required this.instructor});

  final HomeInstructor instructor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        HomeThumbnail(
          asset: instructor.imageAsset,
          size: RatingsReviewsConstants.instructorImageSize,
          radius: ThemeConstants.radius8,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing2,
            children: [
              Text(
                instructor.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                instructor.role,
                maxLines: RatingsReviewsConstants.instructorRoleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Figma's "Rating Slider": five equal buttons 12 apart, the picked ones on
// the warning tint with an amber star, the rest on a low surface with a grey
// one.
class _StarPicker extends StatelessWidget {
  const _StarPicker();

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        for (var i = 0; i < RatingsReviewsConstants.starCount; i++)
          Expanded(
            child: _StarButton(
              selected: i < RatingsReviewsConstants.selectedStarCount,
            ),
          ),
      ],
    );
  }
}

class _StarButton extends StatelessWidget {
  const _StarButton({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: selected
            ? context.appColorExtension.warningContainer
            : Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radius12),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
        child: Center(
          child: HomeSvgIcon(
            selected
                ? AssetsConstants.courseDetailsRatingStar
                : AssetsConstants.ratingsReviewsStarEmpty,
            size: RatingsReviewsConstants.starIconSize,
          ),
        ),
      ),
    );
  }
}

// Figma's multi-line "Input Field": a bordered low-surface box, 100 high.
class _CommentField extends StatelessWidget {
  const _CommentField();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return SizedBox(
      height: RatingsReviewsConstants.commentFieldHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          border: Border.all(color: context.appColorExtension.outlineDim),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing14,
            vertical: ThemeConstants.spacing12,
          ),
          child: TextField(
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            keyboardType: TextInputType.multiline,
            textCapitalization: TextCapitalization.sentences,
            style: labelStyle?.copyWith(color: colorScheme.onSurface),
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: LabelKeys.ratingsReviewsCommentHint.tr,
              hintStyle: labelStyle?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
