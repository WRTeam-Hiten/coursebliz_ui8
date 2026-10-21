// ────────────────────────────────────────────────────────────────
// AppSheetBottomAction
// Figma's "Bottom Action" at the foot of a bottom sheet: the action on the
// lowest surface under a 1px top line, 16 round it. The sheet's own background
// runs under the system navigation inset, so the bar adds that inset to its
// bottom padding.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

enum _AppSheetBottomActionVariant { lined, plain }

/// The bar at the foot of a bottom sheet that holds its action.
class AppSheetBottomAction extends StatelessWidget {
  /// The bar under a 1px top line.
  const AppSheetBottomAction({required this.child, super.key, this.boxShadow})
    : _variant = _AppSheetBottomActionVariant.lined;

  /// The bar without the top line (Figma's Logout frame).
  const AppSheetBottomAction.noTopLine({
    required this.child,
    super.key,
    this.boxShadow,
  }) : _variant = _AppSheetBottomActionVariant.plain;

  /// The action(s) in the bar.
  final Widget child;

  /// The soft shadow some sheets cast up over their content; null casts
  /// none.
  final List<BoxShadow>? boxShadow;

  final _AppSheetBottomActionVariant _variant;

  /// Figma's "Shadow - L" mirrored above the bar, for [boxShadow].
  static List<BoxShadow> softShadow(ColorScheme colorScheme) =>
      AppShadows.softUp(colorScheme);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: _variant == _AppSheetBottomActionVariant.lined
            ? BorderDirectional(
                top: BorderSide(color: context.appColors.outlineDim),
              )
            : null,
        boxShadow: boxShadow,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.s4,
          top: AppSpacing.s4,
          end: AppSpacing.s4,
          bottom: AppSpacing.s4 + bottomInset,
        ),
        child: child,
      ),
    );
  }
}
