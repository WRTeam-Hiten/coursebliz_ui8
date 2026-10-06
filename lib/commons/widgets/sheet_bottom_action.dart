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
  const SheetBottomAction({super.key, required this.child, this.boxShadow});

  final Widget child;

  // The soft shadow some sheets cast up over their content (null: none).
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: BorderDirectional(
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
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
