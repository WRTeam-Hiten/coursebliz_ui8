// ────────────────────────────────────────────────────────────────
// StreakRewardSheet
// Figma's "Reword Bottom sheet", opened by the reward card in the Goal Rewords:
// the course's cover with the close button over its corner, its rating, title
// and price with the discount, and the "View Course" and "Claim Reword" pills
// side by side on the bottom bar. The close button and "Claim Reword" close it;
// "View Course" closes it and opens the course's details.
//
// The cover has no heading above it (the close button sits on the image), so
// this does not use the shared SheetFrame; the sheet is as high as its
// content.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/info_divider.dart';
import '../../../commons/widgets/rating_count_row.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_price_row.dart';
import '../constants/my_streak_constants.dart';
import '../models/streak_reward_details.dart';

class StreakRewardSheet extends StatelessWidget {
  const StreakRewardSheet({super.key, required this.details});

  final StreakRewardDetails details;

  // Fades in while rising a short way, instead of Get.bottomSheet's slide up
  // from below the screen, which is a long way to travel for a sheet this tall.
  // Still attached to the bottom edge at full width; the barrier closes it.
  static void show(StreakRewardDetails details) {
    Get.generalDialog<void>(
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(
        Get.context!,
      ).modalBarrierDismissLabel,
      barrierColor: Get.theme.colorScheme.scrim.withValues(
        alpha: MyStreakConstants.rewardSheetScrimAlpha,
      ),
      transitionDuration: ThemeConstants.pageTransitionDuration,
      pageBuilder: (context, animation, secondaryAnimation) {
        // A dialog route gives no Material, which the pills' text style needs.
        return Material(
          type: MaterialType.transparency,
          child: SafeArea(
            bottom: false,
            child: Align(
              alignment: AlignmentDirectional.bottomCenter,
              child: StreakRewardSheet(details: details),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        // The same curve both ways: closing plays it backwards, so the sheet
        // eases out on the way in and eases in on the way out.
        final eased = animation.drive(
          CurveTween(curve: ThemeConstants.entranceCurve),
        );

        return FadeTransition(
          opacity: eased,
          child: AnimatedBuilder(
            animation: eased,
            child: child,
            builder: (context, child) => Transform.translate(
              offset: Offset(
                0,
                (1 - eased.value) * MyStreakConstants.rewardSheetRise,
              ),
              child: child,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceBright,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(ThemeConstants.radius24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Scrolls when a short screen leaves the body too little room.
              Flexible(
                child: SingleChildScrollView(child: _Content(details: details)),
              ),
              const SheetBottomAction(child: _Actions()),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Container": 16 padding, the cover and the header 12 apart.
class _Content extends StatelessWidget {
  const _Content({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          _Cover(imageAsset: details.imageAsset),
          _Header(details: details),
        ],
      ),
    );
  }
}

// The square cover, 12 radius, with the close button 12 in from its top corner.
class _Cover extends StatelessWidget {
  const _Cover({required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.asset(imageAsset, fit: BoxFit.cover),
          ),
        ),
        const PositionedDirectional(
          top: ThemeConstants.spacing12,
          end: ThemeConstants.spacing12,
          child: SheetCloseButton(),
        ),
      ],
    );
  }
}

// Figma's "Course Header": the rating and the title, then the price line,
// 14 apart.
class _Header extends StatelessWidget {
  const _Header({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: ThemeConstants.spacing14,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: RatingCountRow(
                rating: details.rating,
                ratingsCount: details.ratingsCount,
              ),
            ),
            Text(
              details.title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
        _Price(details: details),
      ],
    );
  }
}

// Price, struck-through original, a divider and the discount in the success
// green, 12 apart.
class _Price extends StatelessWidget {
  const _Price({required this.details});

  final StreakRewardDetails details;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: IntrinsicHeight(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: ThemeConstants.spacing12,
          children: [
            HomePriceRow(
              price: details.price,
              originalPrice: details.originalPrice,
              priceStyle: textTheme.titleMedium,
              originalPriceStyle: textTheme.labelLarge,
              spacing: ThemeConstants.spacing8,
            ),
            const InfoDivider(),
            Text(
              LabelKeys.myStreakPercentOff.trParams({
                'count': '${details.discountPercent}',
              }),
              style: textTheme.labelLarge?.copyWith(
                color: context.appColorExtension.success,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _viewCourse() {
  Get.back<void>();
  Get.toNamed(AppRoutes.courseDetails);
}

// Figma's two equal pills 12 apart: "View Course" on the grey surface under a
// thin line, "Claim Reword" on the inverse surface.
class _Actions extends StatelessWidget {
  const _Actions();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.homeViewCourse.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: colorScheme.surfaceDim,
            onTap: _viewCourse,
          ),
        ),
        Expanded(
          child: CourseDetailsPill(
            label: LabelKeys.myStreakClaimReword.tr,
            color: colorScheme.inverseSurface,
            labelColor: colorScheme.onInverseSurface,
            onTap: Get.back,
          ),
        ),
      ],
    );
  }
}
