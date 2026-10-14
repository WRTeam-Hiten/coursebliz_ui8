// ────────────────────────────────────────────────────────────────
// RatingsReviewsRateCard
// Figma's "Rate Instructor Container": a flat white radius-16 card with the
// instructor's photo, name and role, the five rating stars (three picked to
// start, as drawn; tapping one picks that many), the comment box and the black
// Submit pill. The picked rating lives in the star row; there is nowhere to
// send the review yet, so Submit just goes back to the screen before.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../../instructor_details/models/instructor_details.dart';
import '../constants/ratings_reviews_constants.dart';

class RatingsReviewsRateCard extends StatelessWidget {
  const RatingsReviewsRateCard({super.key, required this.instructor});

  final InstructorDetails instructor;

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
            onTap: Get.back,
          ),
        ],
      ),
    );
  }
}

class _InstructorInfo extends StatelessWidget {
  const _InstructorInfo({required this.instructor});

  final InstructorDetails instructor;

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
// one. Tapping a star picks that many.
class _StarPicker extends StatefulWidget {
  const _StarPicker();

  @override
  State<_StarPicker> createState() => _StarPickerState();
}

class _StarPickerState extends State<_StarPicker> {
  int _rating = RatingsReviewsConstants.initialStarCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        for (var i = 0; i < RatingsReviewsConstants.starCount; i++)
          Expanded(
            child: _StarButton(
              stars: i + 1,
              selected: i < _rating,
              onTap: () => setState(() => _rating = i + 1),
            ),
          ),
      ],
    );
  }
}

class _StarButton extends StatelessWidget {
  const _StarButton({
    required this.stars,
    required this.selected,
    required this.onTap,
  });

  // The rating this button picks (1 to 5).
  final int stars;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(ThemeConstants.radius12);

    return Semantics(
      button: true,
      selected: selected,
      label: '$stars',
      excludeSemantics: true,
      onTap: onTap,
      child: AnimatedContainer(
        duration: ThemeConstants.selectionDuration,
        decoration: BoxDecoration(
          color: selected
              ? context.appColorExtension.warningContainer
              : Theme.of(context).colorScheme.surfaceContainerLow,
          borderRadius: borderRadius,
        ),
        child: Material(
          type: MaterialType.transparency,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
              child: Center(
                child: AnimatedSwitcher(
                  duration: ThemeConstants.selectionDuration,
                  child: HomeSvgIcon(
                    selected
                        ? AssetsConstants.courseDetailsRatingStar
                        : AssetsConstants.ratingsReviewsStarEmpty,
                    key: ValueKey(selected),
                    size: RatingsReviewsConstants.starIconSize,
                  ),
                ),
              ),
            ),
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
