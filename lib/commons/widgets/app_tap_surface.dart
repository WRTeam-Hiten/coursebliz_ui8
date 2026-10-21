// ────────────────────────────────────────────────────────────────
// AppTapSurface
// The tappable surface of a selectable option: a radio row (one of a group),
// a check row (any number), or a chip / tab / toggle tile. It draws an
// optional fill (easing to a new color when the selection changes, and taking
// the pressed layer while held), clips the ripple to [borderRadius], and
// squeezes while held when [pressScale] is given. The child draws the
// option's content; the screen keeps which option is picked.
// Semantics: a radio row is checked within a mutually exclusive group, a
// check row is checked, a chip is a selected button.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_motion.dart';

enum _AppTapSurfaceRole { radio, check, chip }

/// A selectable, tappable option surface with ink and press feedback.
class AppTapSurface extends StatelessWidget {
  /// One option of a group where exactly one is picked (a payment method, a
  /// language, a single-choice filter).
  const AppTapSurface.radio({
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
    this.fill,
    this.borderRadius,
    this.pressScale,
    this.semanticsLabel,
  }) : _role = _AppTapSurfaceRole.radio;

  /// One option of a group where any number are picked (a multi-select
  /// filter, a category tile).
  const AppTapSurface.check({
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
    this.fill,
    this.borderRadius,
    this.pressScale,
    this.semanticsLabel,
  }) : _role = _AppTapSurfaceRole.check;

  /// A chip, tab or toggle button that is on or off.
  const AppTapSurface.chip({
    required this.selected,
    required this.onTap,
    required this.child,
    super.key,
    this.fill,
    this.borderRadius,
    this.pressScale,
    this.semanticsLabel,
  }) : _role = _AppTapSurfaceRole.chip;

  /// Whether this option is the picked one.
  final bool selected;

  /// Called on tap; null leaves the surface still.
  final VoidCallback? onTap;

  /// The option's content.
  final Widget child;

  /// The surface's fill; it eases to a new color over
  /// [AppDurations.selection]. Null draws none (the content or a decoration
  /// around this widget paints the background).
  final Color? fill;

  /// The corners of the fill and of the ripple; null keeps them square.
  final BorderRadius? borderRadius;

  /// How small the surface gets while held (e.g. [AppMotion.pressScaleWide]);
  /// null keeps it still.
  final double? pressScale;

  /// A translated label read instead of the content's own text.
  final String? semanticsLabel;

  final _AppTapSurfaceRole _role;

  @override
  Widget build(BuildContext context) {
    final borderRadius = this.borderRadius;
    final fill = this.fill;
    final pressScale = this.pressScale;
    final hasLabel = semanticsLabel != null;

    // The ink sits in a Material of its own above the fill, so it shows over
    // a card that paints over the page's Material.
    final ink = Material(
      type: MaterialType.transparency,
      shape: borderRadius == null
          ? null
          : RoundedRectangleBorder(borderRadius: borderRadius),
      clipBehavior: borderRadius == null ? Clip.none : Clip.antiAlias,
      child: InkWell(onTap: onTap, child: child),
    );

    final Widget surface;
    if (pressScale != null) {
      surface = AppSpringPress.builder(
        enabled: onTap != null,
        pressedScale: pressScale,
        child: ink,
        builder: (context, pressAmount, ink) => fill == null
            ? ink!
            : _AnimatedFill(
                color: fill,
                pressAmount: pressAmount,
                borderRadius: borderRadius,
                child: ink!,
              ),
      );
    } else if (fill != null) {
      surface = _AnimatedFill(
        color: fill,
        pressAmount: 0,
        borderRadius: borderRadius,
        child: ink,
      );
    } else {
      surface = ink;
    }

    return Semantics(
      button: _role == _AppTapSurfaceRole.chip,
      selected: _role == _AppTapSurfaceRole.chip ? selected : null,
      checked: _role == _AppTapSurfaceRole.chip ? null : selected,
      inMutuallyExclusiveGroup: _role == _AppTapSurfaceRole.radio,
      label: semanticsLabel,
      excludeSemantics: hasLabel,
      // The content's own tap action is excluded with its semantics.
      onTap: hasLabel ? onTap : null,
      child: AppTapTarget(child: surface),
    );
  }
}

// The fill under the ink: eases to a new [color] when the selection changes,
// with the pressed layer [pressAmount] of the way over it.
class _AnimatedFill extends StatelessWidget {
  const _AnimatedFill({
    required this.color,
    required this.pressAmount,
    required this.borderRadius,
    required this.child,
  });

  final Color color;
  final double pressAmount;
  final BorderRadius? borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: color),
      duration: AppDurations.selection,
      builder: (context, animated, child) => DecoratedBox(
        decoration: BoxDecoration(
          color: AppSpringPress.pressedFill(animated ?? color, pressAmount),
          borderRadius: borderRadius,
        ),
        child: child,
      ),
      child: child,
    );
  }
}
