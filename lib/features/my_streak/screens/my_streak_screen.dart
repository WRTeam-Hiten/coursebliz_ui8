// ────────────────────────────────────────────────────────────────
// MyStreakScreen
// What tapping the streak on Home opens.
// Layout: pinned white top bar → the streak summary, streak goals and goal
// rewards cards 14 apart, rising in together, on the Primary/Fixed page
// background.
// Local state: the loaded streak, the error flag and the request id.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_scaffold.dart';
import 'package:foxora/commons/widgets/app_scroll_body.dart';
import 'package:foxora/commons/widgets/app_top_bar.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_streak/models/my_streak.dart';
import 'package:foxora/features/my_streak/repositories/data_repository.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_goals_card.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_rewards_card.dart';
import 'package:foxora/features/my_streak/widgets/my_streak_summary_card.dart';
import 'package:get/get.dart';

class MyStreakScreen extends StatefulWidget {
  const MyStreakScreen({super.key});

  @override
  State<MyStreakScreen> createState() => _MyStreakScreenState();
}

class _MyStreakScreenState extends State<MyStreakScreen> {
  static const MyStreakRepository _repository = MyStreakRepository();

  MyStreak? _streak;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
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
    return AppScaffold(
      topBar: AppTopBar(title: AppStrings.myStreakTitle.tr),
      body: AppLoadState<MyStreak>(
        data: _streak,
        hasError: _hasError,
        onRetry: _load,
        builder: (context, streak) => AppScrollBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s3Half,
            children: [
              MyStreakSummaryCard(streak: streak),
              MyStreakGoalsCard(goals: streak.goals),
              MyStreakRewardsCard(rewards: streak.rewards),
            ],
          ),
        ),
      ),
    );
  }
}
