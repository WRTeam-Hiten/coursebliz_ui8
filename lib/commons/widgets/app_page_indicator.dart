// ────────────────────────────────────────────────────────────────
// AppPageIndicator
// A centered row of page marks, one per page: the mark of the page in view is
// wide and dark, the rest short and light. Each mark stretches and darkens as
// [position] (in pages; 1.5 is half way from the second page to the third)
// comes up to its page and shrinks as it leaves, so a pager's marks follow
// the finger from the first pixel. A whole-number position draws the plain
// two-state row.
// Variants:
//   .dots — 6 high, 6 → 24 wide, 6 apart, fully rounded, at 80% opacity.
//   .bars — 4 high, 12 → 32 wide, 8 apart, 12 corner radius, opaque.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The theme roles a page indicator's marks blend between.
enum AppPageIndicatorTone {
  /// onSurface for the page in view, surfaceContainer for the rest.
  neutral,

  /// onSurface for the page in view, surfaceContainerHigh for the rest.
  neutralHigh,

  /// primary for the page in view, primaryFixedDim for the rest.
  brand,
}

enum _AppPageIndicatorVariant { dots, bars }

/// A row of page marks, one per page, following a pager's [position].
class AppPageIndicator extends StatelessWidget {
  /// Round-ended dots, 6 high, the current one 24 wide.
  const AppPageIndicator.dots({
    required this.count,
    required this.position,
    super.key,
    this.tone = AppPageIndicatorTone.neutral,
  }) : _variant = _AppPageIndicatorVariant.dots;

  /// Short bars, 4 high, the current one 32 wide.
  const AppPageIndicator.bars({
    required this.count,
    required this.position,
    super.key,
    this.tone = AppPageIndicatorTone.neutral,
  }) : _variant = _AppPageIndicatorVariant.bars;

  static const double _dotHeight = 6;
  static const double _dotIdleWidth = 6;
  static const double _dotActiveWidth = 24;
  static const double _dotAlpha = 0.8;

  static const double _barHeight = 4;
  static const double _barIdleWidth = 12;
  static const double _barActiveWidth = 32;

  /// How many pages there are.
  final int count;

  /// Where the pager is, in pages: the current index, or a fraction while a
  /// swipe is under way.
  final double position;

  /// The colors the marks blend between.
  final AppPageIndicatorTone tone;

  final _AppPageIndicatorVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (idle, active) = switch (tone) {
      AppPageIndicatorTone.neutral => (
        colorScheme.surfaceContainer,
        colorScheme.onSurface,
      ),
      AppPageIndicatorTone.neutralHigh => (
        colorScheme.surfaceContainerHigh,
        colorScheme.onSurface,
      ),
      AppPageIndicatorTone.brand => (
        colorScheme.primaryFixedDim,
        colorScheme.primary,
      ),
    };
    final isDots = _variant == _AppPageIndicatorVariant.dots;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: isDots ? AppSpacing.s1Half : AppSpacing.s2,
      children: [
        for (var page = 0; page < count; page++)
          _Mark(
            // 1 for the page in view, 0 for a page a whole page away.
            amount: 1 - (position - page).abs().clamp(0.0, 1.0),
            idle: idle,
            active: active,
            variant: _variant,
          ),
      ],
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark({
    required this.amount,
    required this.idle,
    required this.active,
    required this.variant,
  });

  final double amount;
  final Color idle;
  final Color active;
  final _AppPageIndicatorVariant variant;

  @override
  Widget build(BuildContext context) {
    final color = Color.lerp(idle, active, amount)!;
    final (idleWidth, activeWidth, height, radius, fill) = switch (variant) {
      _AppPageIndicatorVariant.dots => (
        AppPageIndicator._dotIdleWidth,
        AppPageIndicator._dotActiveWidth,
        AppPageIndicator._dotHeight,
        AppRadius.lg,
        color.withValues(alpha: AppPageIndicator._dotAlpha),
      ),
      _AppPageIndicatorVariant.bars => (
        AppPageIndicator._barIdleWidth,
        AppPageIndicator._barActiveWidth,
        AppPageIndicator._barHeight,
        AppRadius.md,
        color,
      ),
    };

    return SizedBox(
      width: lerpDouble(idleWidth, activeWidth, amount),
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
