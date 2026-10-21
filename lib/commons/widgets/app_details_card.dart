// ────────────────────────────────────────────────────────────────
// AppDetailsCard
// Figma's white content card on 16 padding: radius 24 with the soft "Shadow
// - L" by default (the course card is 20, the instructor card 12 and flat).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A Course Details card: the white card with 16 padding and an optional soft shadow.
class AppDetailsCard extends StatelessWidget {
  /// Wraps [child] in the card.
  const AppDetailsCard({
    required this.child,
    super.key,
    this.radius = AppRadius.xxl,
    this.hasShadow = true,
    this.onTap,
  });

  /// The card's content.
  final Widget child;

  /// The corner radius.
  final double radius;

  /// Whether the card casts Figma's "Shadow - L".
  final bool hasShadow;

  /// Makes the whole card tappable (the instructor card opens the profile).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: radius,
      onTap: onTap,
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      boxShadow: hasShadow
          ? AppShadows.soft(Theme.of(context).colorScheme)
          : null,
      child: child,
    );
  }
}
