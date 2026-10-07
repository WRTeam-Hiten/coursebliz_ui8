// ────────────────────────────────────────────────────────────────
// MyStreakScreen
// What tapping the streak on Home opens: a pinned white top bar above the
// scrolling streak summary, streak goals and goal rewords cards, on the
// Primary/Fixed page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/back_top_bar.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/my_streak.dart';
import '../repositories/data_repository.dart';
import '../widgets/my_streak_goals_card.dart';
import '../widgets/my_streak_rewards_card.dart';
import '../widgets/my_streak_summary_card.dart';

class MyStreakScreen extends StatelessWidget {
  const MyStreakScreen({super.key});

  static const MyStreakRepository _repository = MyStreakRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the white top bar (light ones in dark mode,
    // where that bar is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BackTopBar(title: LabelKeys.myStreakTitle.tr),
              Expanded(child: _Body(streak: _repository.getStreak())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding all round, the three cards 14 apart.
class _Body extends StatelessWidget {
  const _Body({required this.streak});

  final MyStreak streak;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the cards scroll clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      child: FadeSlideIn(
        child: HomeContentWidth(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: ThemeConstants.spacing16,
              top: ThemeConstants.spacing16,
              end: ThemeConstants.spacing16,
              bottom: ThemeConstants.spacing16 + bottomInset,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing14,
              children: [
                MyStreakSummaryCard(streak: streak),
                MyStreakGoalsCard(goals: streak.goals),
                MyStreakRewardsCard(rewards: streak.rewards),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
