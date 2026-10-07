// ────────────────────────────────────────────────────────────────
// MyStreakRewardIndicators
// The row of small bars under the reward card, one per reward, the first one
// long and dark as the card on show.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/my_streak_constants.dart';

class MyStreakRewardIndicators extends StatelessWidget {
  const MyStreakRewardIndicators({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: ThemeConstants.spacing8,
      children: [
        for (var i = 0; i < count; i++)
          SizedBox(
            width: i == 0
                ? MyStreakConstants.indicatorActiveWidth
                : MyStreakConstants.indicatorWidth,
            height: MyStreakConstants.indicatorHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: i == 0
                    ? colorScheme.onSurface
                    : colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(ThemeConstants.radius12),
              ),
            ),
          ),
      ],
    );
  }
}
