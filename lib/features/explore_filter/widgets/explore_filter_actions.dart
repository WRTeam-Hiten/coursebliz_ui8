// ────────────────────────────────────────────────────────────────
// ExploreFilterActions
// Figma's "Bottom Action" of the filter sheet: Clear (drawn grayed out, as in
// every Figma frame, but tappable) and Apply, side by side, 12 apart, with the
// soft shadow ("Shadow - L") cast up over the options.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

class ExploreFilterActions extends StatelessWidget {
  const ExploreFilterActions({
    required this.onClear,
    required this.onApply,
    super.key,
  });

  final VoidCallback onClear;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppSheetBottomAction(
      boxShadow: AppShadows.softUp(colorScheme),
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Expanded(
            child: AppPillButton(
              label: AppStrings.exploreFilterClear.tr,
              color: colorScheme.surfaceDim,
              labelColor: colorScheme.onSurfaceVariant,
              onTap: onClear,
            ),
          ),
          Expanded(
            child: AppPillButton(
              label: AppStrings.exploreFilterApply.tr,
              color: colorScheme.inverseSurface,
              labelColor: colorScheme.onInverseSurface,
              onTap: onApply,
            ),
          ),
        ],
      ),
    );
  }
}
