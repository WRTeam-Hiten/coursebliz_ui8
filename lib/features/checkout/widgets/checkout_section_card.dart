// ────────────────────────────────────────────────────────────────
// CheckoutSectionCard
// Figma's "Details Container": a white radius-24 card with a soft shadow,
// a heading row (optional leading icon and trailing action), a divider, then
// the section's content, all 16 apart on 16 padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';

class CheckoutSectionCard extends StatelessWidget {
  const CheckoutSectionCard({
    required this.title,
    required this.children,
    super.key,
    this.leading,
    this.trailing,
  });

  final String title;
  final List<Widget> children;
  final Widget? leading;
  final Widget? trailing;

  // Figma's heading row height.
  static const double _headingHeight = 20;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final leading = this.leading;
    final trailing = this.trailing;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        boxShadow: AppShadows.soft(colorScheme),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s4,
          children: [
            Row(
              spacing: AppSpacing.s2Half,
              children: [
                ?leading,
                Expanded(
                  child: SizedBox(
                    height: _headingHeight,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: colorScheme.onSurface),
                      ),
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const Divider(
              height: AppStroke.hairline,
              thickness: AppStroke.hairline,
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
