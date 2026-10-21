// ────────────────────────────────────────────────────────────────
// AppPillButton
// Figma's full-width pill button: 24 / 16 padding, bold 16 label (optionally
// followed by an icon), optionally outlined. Used by the Course Details bottom bar (Free Preview, Enroll Now)
// and the Ratings & Reviews "Submit". Drawn static unless `onTap` is given,
// which also makes it squeeze while held (AppSpringPress).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// Figma's full-width pill button with press feedback.
class AppPillButton extends StatelessWidget {
  /// A [color] pill labelled [label] in [labelColor].
  const AppPillButton({
    required this.label,
    required this.color,
    required this.labelColor,
    super.key,
    this.borderColor,
    this.trailing,
    this.onTap,
  });

  /// The label (already translated).
  final String label;

  /// The fill.
  final Color color;

  /// The label color.
  final Color labelColor;

  /// A 1px outline; null draws none.
  final Color? borderColor;

  /// An icon 12 after the label (Figma's Download pill).
  final Widget? trailing;

  /// Called when tapped; null draws a static pill.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;
    final trailing = this.trailing;
    final onTap = this.onTap;
    final text = Text(
      label,
      maxLines: 1,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(color: labelColor),
    );

    final content = Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.s6,
        vertical: AppSpacing.s4,
      ),
      // A label that does not fit (a narrow phone, a large text size)
      // scales down instead of being cut off.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: trailing == null
            ? text
            : Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.s3,
                children: [text, trailing],
              ),
      ),
    );

    Widget pill(Color fill, Widget inside) => DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: borderColor == null ? null : Border.all(color: borderColor),
      ),
      child: inside,
    );

    if (onTap == null) return pill(color, content);

    // A tappable pill squeezes and takes the pressed fill while held. The ink
    // sits inside the fill, so it keeps the exact geometry of a static one.
    return AppSpringPress.builder(
      pressedScale: AppMotion.pressScaleWide,
      child: Material(
        type: MaterialType.transparency,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: onTap, child: content),
      ),
      builder: (context, pressAmount, ink) =>
          pill(AppSpringPress.pressedFill(color, pressAmount), ink!),
    );
  }
}
