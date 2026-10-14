// ────────────────────────────────────────────────────────────────
// RoundButton
// A round icon button: a circle of `color` (optionally with a 1px outline)
// (and optionally a shadow) around `child`, which squeezes while held (SpringPress) and ripples inside
// the circle. The ink sits inside the fill, so a tappable button keeps the
// exact geometry of a static one. Shared by the round like / share / play /
// send buttons.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';
import 'spring_press.dart';

class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.color,
    required this.padding,
    required this.child,
    required this.onTap,
    this.borderColor,
    this.boxShadow,
  });

  final Color color;
  final double padding;
  final Widget child;
  final VoidCallback onTap;
  final Color? borderColor;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return SpringPress.builder(
      pressedScale: ThemeConstants.pressScaleRound,
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsetsDirectional.all(padding),
            child: child,
          ),
        ),
      ),
      builder: (context, pressAmount, ink) => DecoratedBox(
        decoration: BoxDecoration(
          color: SpringPress.pressedFill(color, pressAmount),
          shape: BoxShape.circle,
          border: borderColor == null ? null : Border.all(color: borderColor),
          boxShadow: boxShadow,
        ),
        child: ink,
      ),
    );
  }
}
