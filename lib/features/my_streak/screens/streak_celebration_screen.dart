// ────────────────────────────────────────────────────────────────
// StreakCelebrationScreen
// Figma's full-screen "My Streak" on the brand blue: the moment the day's
// streak is earned.
// Layout: the white round back button on the page (AppTopBar.bare) → the big
// flame with "23 Day Streak" and the week in a white card, centered in the
// page → the black "Continue Learning" pill at the bottom, which opens My
// Learning. Its pieces play in once the page has arrived: the flame pops, the
// count ticks over from the day before, the week's days check in one by one
// and the pill rises last (StreakCelebrationStage).
// Opened with the streak (a MyStreak) as its argument; without one it loads
// the streak itself.
// Local state: the streak, the error flag and the request id.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/constants/my_streak_constants.dart';
import 'package:foxora/features/my_streak/models/my_streak.dart';
import 'package:foxora/features/my_streak/repositories/data_repository.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_info.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_week.dart';
import 'package:foxora/features/my_streak/widgets/streak_celebration_stage.dart';
import 'package:get/get.dart';

class StreakCelebrationScreen extends StatefulWidget {
  const StreakCelebrationScreen({super.key});

  @override
  State<StreakCelebrationScreen> createState() =>
      _StreakCelebrationScreenState();
}

class _StreakCelebrationScreenState extends State<StreakCelebrationScreen> {
  static const MyStreakRepository _repository = MyStreakRepository();

  MyStreak? _streak;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    final arguments = Get.arguments;
    if (arguments is MyStreak) {
      _streak = arguments;
    } else {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final streak = await _repository.fetchStreak();
      if (!mounted || requestId != _requestId) return;
      setState(() => _streak = streak);
    } on Object {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      backgroundColor: theme.colorScheme.primary,
      // The page is the brand blue in light and dark alike, so the status
      // bar icons are light on it either way.
      overlayStyle: SystemUiOverlayStyle.light,
      topBar: const AppTopBar.bare(),
      // The loader spins in the page's light tone, not the brand blue it
      // sits on.
      body: Theme(
        data: theme.copyWith(
          progressIndicatorTheme: theme.progressIndicatorTheme.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        child: AppLoadState<MyStreak>(
          data: _streak,
          hasError: _hasError,
          onRetry: _load,
          builder: (context, streak) => _Body(streak: streak),
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding, the streak centered in what the pill leaves,
// 14 above the pill. On a short screen the page scrolls rather than squeezing,
// so it is a fill-remaining sliver rather than an AppScrollBody.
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
          child: AppContentWidth(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                start: AppSpacing.s4,
                top: AppSpacing.s4,
                end: AppSpacing.s4,
                bottom: AppSpacing.s4 + bottomInset,
              ),
              child: StreakCelebrationStage(
                kept: [for (final day in streak.week) day.isDone],
                builder: (context, motion) => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.s3Half,
                  children: [
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: AppSpacing.s6,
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
                                child: AppCard(
                                  padding: const EdgeInsetsDirectional.all(
                                    AppSpacing.s4,
                                  ),
                                  child: MyStreakWeek(
                                    days: streak.week,
                                    labelGap: AppSpacing.s1,
                                    motion: motion,
                                    isSelectable: true,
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
                        child: AppPillButton(
                          label: AppStrings.myStreakContinueLearning.tr,
                          color: colorScheme.inverseSurface,
                          labelColor: colorScheme.onInverseSurface,
                          onTap: () =>
                              AppNavigator.openHomeTab(HomeNavTab.myLearning),
                          trailing: AppIcon(
                            AppAssets.homeArrowRight,
                            size: AppIconSize.s20,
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
