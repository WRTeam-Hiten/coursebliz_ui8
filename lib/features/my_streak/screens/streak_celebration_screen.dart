// ────────────────────────────────────────────────────────────────
// StreakCelebrationScreen
// Figma's full-screen "My Streak" on the brand blue: the moment the day's
// streak is earned. A white round back button on top, the big flame with
// "23 Day's Streak" and the week in a white card centered in the page, and the
// black "Continue Learning" pill at the bottom, which opens My Learning. Drawn
// as in Figma, once its
// pieces have played in: the flame pops, the count ticks over from the day
// before, the week's days check in one by one and the pill rises last (see
// StreakCelebrationMotion).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/utils/screen_size.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../category_courses/widgets/category_courses_back_arrow.dart';
import '../../category_courses/widgets/category_courses_icon_button.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_nav_item.dart' show HomeNavTab;
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_streak_constants.dart';
import '../models/my_streak.dart';
import '../repositories/data_repository.dart';
import '../widgets/my_streak_info.dart';
import '../widgets/my_streak_week.dart';
import '../widgets/streak_celebration_motion.dart';

class StreakCelebrationScreen extends StatelessWidget {
  const StreakCelebrationScreen({super.key});

  static const MyStreakRepository _repository = MyStreakRepository();

  @override
  Widget build(BuildContext context) {
    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        // The page is the brand blue in light and dark alike, so the status
        // bar icons are light on it either way.
        value: SystemUiOverlayStyle.light.copyWith(
          statusBarColor: Colors.transparent,
        ),
        child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.primary,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _TopBar(),
              Expanded(child: _Body(streak: _repository.getStreak())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Top App bar": status-bar space above the white round back button,
// on the page itself (no white bar, no title).
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    final topPadding = ScreenSize.topInset(
      context,
      ThemeConstants.statusBarMinHeight,
    );

    return Padding(
      padding: EdgeInsetsDirectional.only(top: topPadding),
      child: HomeContentWidth(
        child: SizedBox(
          height: ThemeConstants.appBarHeight,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: ThemeConstants.spacing16,
            ),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: CategoryCoursesIconButton(
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                onPressed: Get.back,
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                child: const CategoryCoursesBackArrow(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding, the streak centered in what the pill leaves,
// 14 above the pill. On a short screen the page scrolls rather than squeezing.
class _Body extends StatelessWidget {
  const _Body({required this.streak});

  final MyStreak streak;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // No bottom bar here, so the pill sits clear of the system navigation
    // inset instead of under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: HomeContentWidth(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: ThemeConstants.spacing16,
                top: ThemeConstants.spacing16,
                end: ThemeConstants.spacing16,
                bottom: ThemeConstants.spacing16 + bottomInset,
              ),
              child: StreakCelebrationStage(
                kept: [for (final day in streak.week) day.isDone],
                builder: (context, motion) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: ThemeConstants.spacing14,
                  children: [
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: ThemeConstants.spacing24,
                          children: [
                            MyStreakInfo(
                              days: streak.days,
                              flameSize: MyStreakConstants.celebrationFlameSize,
                              flameColor: colorScheme.onPrimary,
                              titleColor: colorScheme.onPrimary,
                              messageColor: colorScheme.onPrimary.withValues(
                                alpha:
                                    MyStreakConstants.celebrationMessageAlpha,
                              ),
                              motion: motion,
                            ),
                            Opacity(
                              opacity: motion.weekFade.clamp(0.0, 1.0),
                              child: Transform.translate(
                                offset: Offset(0, motion.weekRise),
                                child: HomeCard(
                                  padding: const EdgeInsetsDirectional.all(
                                    ThemeConstants.spacing16,
                                  ),
                                  child: MyStreakWeek(
                                    days: streak.week,
                                    labelGap: ThemeConstants.spacing4,
                                    motion: motion,
                                    selectable: true,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: motion.buttonFade.clamp(0.0, 1.0),
                      child: Transform.translate(
                        offset: Offset(0, motion.buttonRise),
                        child: CourseDetailsPill(
                          label: LabelKeys.myStreakContinueLearning.tr,
                          color: colorScheme.inverseSurface,
                          labelColor: colorScheme.onInverseSurface,
                          onTap: () => Get.offAllNamed(
                            AppRoutes.home,
                            arguments: HomeNavTab.myLearning,
                          ),
                          trailing: HomeSvgIcon(
                            AssetsConstants.homeArrowRight,
                            size: ThemeConstants.iconSize20,
                            color: colorScheme.onInverseSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
