// ────────────────────────────────────────────────────────────────
// HomeTopSection
// Blue header (avatar, greeting, streak) > hero heading > horizontal
// featured course cards overlapping the header's bottom edge
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../constants/home_constants.dart';
import '../models/home_course.dart';
import '../models/home_user.dart';
import 'home_content_width.dart';
import 'home_featured_carousel.dart';
import 'home_svg_icon.dart';

// White text on the brand-blue header. The header is `primary` in light and
// dark alike, so its text is theme-invariant.
const Color _onBrandHeader = AppColors.neutral100;

class HomeTopSection extends StatelessWidget {
  const HomeTopSection({
    super.key,
    required this.user,
    required this.featuredCourses,
  });

  final HomeUser user;
  final List<HomeCourse> featuredCourses;

  // How tall the hero heading needs to be: Figma's two lines, or more when a
  // larger text size or a narrower phone wraps it onto another line. The blue
  // header and the cards on it move down by the extra, so no line is cut off.
  static double _heroHeadingHeight(BuildContext context, double maxWidth) {
    final padding = MediaQuery.paddingOf(context);
    final columnWidth = math.min(
      ThemeConstants.contentMaxWidth,
      maxWidth - padding.left - padding.right,
    );
    final painter = TextPainter(
      text: TextSpan(
        text: LabelKeys.homeHeroTitle.tr,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: columnWidth - 2 * ThemeConstants.spacing16);
    final height = painter.height;
    painter.dispose();
    return math.max(HomeConstants.heroHeadingHeight, height);
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      HomeConstants.statusBarMinHeight,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final heroHeight = _heroHeadingHeight(context, constraints.maxWidth);

        return Stack(
          children: [
            // ── Blue background (runs 38 under the featured cards) ──
            PositionedDirectional(
              top: 0,
              start: 0,
              end: 0,
              height:
                  topPadding +
                  HomeConstants.headerHeight +
                  HomeConstants.headingHeight +
                  heroHeight -
                  HomeConstants.heroHeadingHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(ThemeConstants.radius16),
                  ),
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: topPadding),
                HomeContentWidth(child: _Header(user: user)),
                HomeContentWidth(child: _HeroHeading(height: heroHeight)),
                HomeFeaturedCarousel(courses: featuredCourses),
              ],
            ),
          ],
        );
      },
    );
  }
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
        horizontal: ThemeConstants.spacing16,
        vertical: ThemeConstants.spacing12,
      ),
      child: Row(
        spacing: ThemeConstants.spacing12,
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
              child: Image.asset(user.avatarAsset, fit: BoxFit.cover),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              spacing: ThemeConstants.spacing2,
              children: [
                Text(
                  LabelKeys.homeGreeting.tr,
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColorsBoby.primary70,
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

    final borderRadius = BorderRadius.circular(ThemeConstants.radius12);

    return SpringPress.builder(
      // The ripple sits inside the fill, so the chip keeps its exact size.
      child: Material(
        type: MaterialType.transparency,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Get.toNamed(AppRoutes.myStreak),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              ThemeConstants.spacing12,
              ThemeConstants.spacing12,
              HomeConstants.streakChipEndPadding,
              ThemeConstants.spacing12,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: ThemeConstants.spacing8,
              children: [
                const HomeSvgIcon(
                  AssetsConstants.homeStreak,
                  size: ThemeConstants.iconSize18,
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
          color: SpringPress.pressedFill(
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
  const _HeroHeading({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: ThemeConstants.spacing16,
        end: ThemeConstants.spacing16,
        top: ThemeConstants.spacing16,
      ),
      child: SizedBox(
        height: height,
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            LabelKeys.homeHeroTitle.tr,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: _onBrandHeader),
          ),
        ),
      ),
    );
  }
}
