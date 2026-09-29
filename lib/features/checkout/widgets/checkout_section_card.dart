// ────────────────────────────────────────────────────────────────
// CheckoutSectionCard
// Figma's "Details Container": a white radius-24 card with a soft shadow,
// a heading row (optional leading icon and trailing action), a divider, then
// the section's content, all 16 apart on 16 padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/checkout_constants.dart';

class CheckoutSectionCard extends StatelessWidget {
  const CheckoutSectionCard({
    super.key,
    required this.title,
    required this.children,
    this.leading,
    this.trailing,
  });

  final String title;
  final List<Widget> children;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final leading = this.leading;
    final trailing = this.trailing;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(ThemeConstants.radius24),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(
              alpha: CheckoutConstants.shadowAlpha,
            ),
            offset: const Offset(0, CheckoutConstants.shadowOffsetY),
            blurRadius: CheckoutConstants.shadowBlur,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing16,
          children: [
            Row(
              spacing: ThemeConstants.spacing10,
              children: [
                ?leading,
                Expanded(
                  child: SizedBox(
                    height: CheckoutConstants.cardHeadingHeight,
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
              height: ThemeConstants.hairlineThickness,
              thickness: ThemeConstants.hairlineThickness,
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}
