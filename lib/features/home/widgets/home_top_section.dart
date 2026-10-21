// ────────────────────────────────────────────────────────────────
// HomeTopSection
// Blue header (avatar, greeting, streak) > hero heading > horizontal
// featured course cards overlapping the blue's rounded bottom edge. The blue
// is as tall as the header and heading need (a larger text size or a narrow
// phone wraps the heading further) and runs on behind the top of the cards.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/models/course.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_user.dart';
import 'package:foxora/features/home/widgets/home_featured_carousel.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:get/get.dart';

class HomeTopSection extends StatelessWidget {
  const HomeTopSection({
    required this.user,
    required this.featuredCourses,
    super.key,
  });

  final HomeUser user;
  final List<Course> featuredCourses;

  @override
  Widget build(BuildContext context) {
    final brand = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColoredBox(
          color: brand,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: ScreenSize.topInset(
                  context,
                  HomeConstants.statusBarMinHeight,
                ),
              ),
              AppContentWidth(child: _Header(user: user)),
              const AppContentWidth(child: _HeroHeading()),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            // The blue runs on behind the top of the cards, ending in rounded
            // corners. It starts a pixel up, under the blue above, so the two
            // fills meet without a seam.
            PositionedDirectional(
              top: -_seamOverlap,
              start: 0,
              end: 0,
              height: HomeConstants.headerRunOn + _seamOverlap,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: brand,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(AppRadius.lg),
                  ),
                ),
              ),
            ),
            HomeFeaturedCarousel(courses: featuredCourses),
          ],
        ),
      ],
    );
  }

  // How far the rounded run-on reaches up under the blue above it (any value
  // of at least a device pixel does).
  static const double _seamOverlap = 1;
}

class _Header extends StatelessWidget {
  const _Header({required this.user});

  final HomeUser user;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s4,
        vertical: AppSpacing.s3,
      ),
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Container(
            width: HomeConstants.avatarSize,
            height: HomeConstants.avatarSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colorScheme.onPrimary,
            ),
            foregroundDecoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: colorScheme.onPrimary),
            ),
            child: ClipOval(
              child: AppImage(user.avatarAsset, fit: BoxFit.cover),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.sHalf,
              children: [
                Text(
                  AppStrings.homeGreeting.tr,
                  style: textTheme.labelMedium?.copyWith(
                    color: context.appColors.brandFixed70,
                  ),
                ),
                Text(
                  user.name,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ],
            ),
          ),
          _StreakChip(days: user.streakDays),
        ],
      ),
    );
  }
}

class _StreakChip extends StatelessWidget {
  const _StreakChip({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final borderRadius = BorderRadius.circular(AppRadius.md);

    return AppSpringPress.builder(
      // The ripple sits inside the fill, so the chip keeps its exact size.
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Get.toNamed<void>(AppRoutes.myStreak),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.s3,
              AppSpacing.s3,
              HomeConstants.streakChipEndPadding,
              AppSpacing.s3,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.s2,
              children: [
                const AppIcon(
                  AppAssets.homeStreak,
                  size: AppIconSize.s18,
                ),
                Text(
                  '$days',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      builder: (context, pressAmount, ink) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppSpringPress.pressedFill(
            colorScheme.surfaceContainerLowest,
            pressAmount,
          ),
          borderRadius: borderRadius,
        ),
        child: ink,
      ),
    );
  }
}

class _HeroHeading extends StatelessWidget {
  const _HeroHeading();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppSpacing.s4,
        end: AppSpacing.s4,
        top: AppSpacing.s4,
      ),
      // Figma's two lines at least, centered in them; more lines grow it.
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: HomeConstants.heroHeadingMinHeight,
        ),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            AppStrings.homeHeroTitle.tr,
            style:
                Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(
                  color: context.appColors.onFixed,
                ),
          ),
        ),
      ),
    );
  }
}
