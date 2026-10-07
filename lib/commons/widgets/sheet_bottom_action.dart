// ────────────────────────────────────────────────────────────────
// SheetBottomAction
// Figma's "Bottom Action" at the foot of a bottom sheet: the action on the
// lowest surface under a 1px top line, 16 round it. The sheet's own background
// runs under the system navigation inset, so the bar adds that inset to its
// bottom padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';
import '../../core/theme/app_color_extension.dart';

class SheetBottomAction extends StatelessWidget {
  const SheetBottomAction({
    super.key,
    required this.child,
    this.boxShadow,
    this.hasTopLine = true,
  });

  final Widget child;

  // Whether the 1px line runs along the top; Figma's Logout frame draws none.
  final bool hasTopLine;

  // The soft shadow some sheets cast up over their content (null: none).
  final List<BoxShadow>? boxShadow;

  // Figma's "Shadow - L" mirrored above the bar: what the Billing Details,
  // System Language and Logout sheets pass as their `boxShadow`.
  static List<BoxShadow> softShadow(ColorScheme colorScheme) => [
    BoxShadow(
      color: colorScheme.shadow.withValues(
        alpha: ThemeConstants.sheetShadowAlpha,
      ),
      offset: const Offset(0, -ThemeConstants.sheetShadowOffsetY),
      blurRadius: ThemeConstants.sheetShadowBlur,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: hasTopLine
            ? BorderDirectional(
                top: BorderSide(color: context.appColorExtension.outlineDim),
              )
            : null,
        boxShadow: boxShadow,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: ThemeConstants.spacing16,
          top: ThemeConstants.spacing16,
          end: ThemeConstants.spacing16,
          bottom: ThemeConstants.spacing16 + bottomInset,
        ),
        child: child,
      ),
    );
  }
}
