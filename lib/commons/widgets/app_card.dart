// ────────────────────────────────────────────────────────────────
// AppCard
// Figma's white rounded card (radius 16, or 24 on the instructor listing's
// full cards via `radius`) used by the featured, running, course and
// instructor cards; `borderColor` adds the 1px outline the instructor cards
// draw where they sit on a white section, and `onTap` makes the whole card
// a button with a ripple (a button inside it still takes its own taps).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The app's white rounded card.
class AppCard extends StatelessWidget {
  /// A card with [padding] around [child]; tappable when [onTap] is set.
  const AppCard({
    required this.child,
    super.key,
    this.padding = const EdgeInsetsDirectional.all(AppSpacing.s3),
    this.boxShadow,
    this.borderColor,
    this.radius = AppRadius.lg,
    this.onTap,
  });

  /// The card's content.
  final Widget child;

  /// The corner radius.
  final double radius;

  /// The space between the edge and [child].
  final EdgeInsetsGeometry padding;

  /// The card's shadow; null casts none.
  final List<BoxShadow>? boxShadow;

  /// A 1px outline; null draws none.
  final Color? borderColor;

  /// Called when tapped; null makes the card static.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;
    final onTap = this.onTap;
    final content = Padding(padding: padding, child: child);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(radius),
        border: borderColor == null ? null : Border.all(color: borderColor),
        boxShadow: boxShadow,
      ),
      child: onTap == null
          ? content
          : Material(
              type: MaterialType.transparency,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}
