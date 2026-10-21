// ────────────────────────────────────────────────────────────────
// AppTextAction
// Centered "label + arrow" call to action ("Enroll Now →",
// "Start Learning ▷") that closes a card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A centered label followed by an icon, tappable as a whole.
class AppTextAction extends StatelessWidget {
  /// Shows [label] then [icon].
  const AppTextAction({
    required this.label,
    required this.icon,
    super.key,
    this.onTap,
  });

  /// The label (already translated).
  final String label;

  /// The SVG asset path.
  final String icon;

  /// Called when tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppTapTarget(
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.s2Half,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            AppIcon(icon, size: AppIconSize.s18),
          ],
        ),
      ),
    );
  }
}
