// ────────────────────────────────────────────────────────────────
// AppSearchBar
// Figma's "Searchbar": a search field with the round filter button beside
// it, 16 padding at the sides and below. Shared by the category course
// listing and the Explore screen, whose round filter button is padded more
// (`filterPadding`).
//
// Explore also drives the field itself (`controller`, `focusNode`) and, while
// searching, draws it `active` (white with a brand outline and a dark icon)
// behind a back button (`onBack`), with 16 between the three and 16 above.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_icon_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// The search field with a back arrow while active and a filter button.
class AppSearchBar extends StatelessWidget {
  /// A search field driven by [controller] and [focusNode].
  const AppSearchBar({
    super.key,
    this.filterPadding = AppSpacing.s2,
    this.controller,
    this.focusNode,
    this.active = false,
    this.onBack,
    this.onFilterPressed,
  });

  /// The padding of the filter button.
  final double filterPadding;

  /// The field's text.
  final TextEditingController? controller;

  /// The field's focus.
  final FocusNode? focusNode;

  /// Whether the search is open (shows the back arrow).
  final bool active;

  /// Non-null adds the back button before the field.
  final VoidCallback? onBack;

  /// What the round filter button opens (null: it does nothing).
  final VoidCallback? onFilterPressed;

  // The field's place in the row is keyed so it keeps its focus and text when
  // the back button appears beside it.
  static const ValueKey<String> _fieldKey = ValueKey('search-field');

  @override
  Widget build(BuildContext context) {
    final onBack = this.onBack;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: AppSpacing.s4,
        top: onBack == null ? 0 : AppSpacing.s4,
        end: AppSpacing.s4,
        bottom: AppSpacing.s4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: onBack == null ? AppSpacing.s3 : AppSpacing.s4,
        children: [
          if (onBack != null)
            AppIconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: onBack,
              child: const AppBackArrow(),
            ),
          Expanded(
            key: _fieldKey,
            child: _SearchField(
              controller: controller,
              focusNode: focusNode,
              active: active,
            ),
          ),
          AppIconButton(
            tooltip: AppStrings.categoryCoursesFilter.tr,
            onPressed: onFilterPressed,
            padding: filterPadding,
            child: const AppIcon(
              AppAssets.categoryCoursesFilter,
              size: AppIconSize.s24,
            ),
          ),
        ],
      ),
    );
  }
}

// Height comes from the 24 icon + 12 padding on each side (Figma's 48); the
// 1px outline is drawn inside that box, as Figma's stroke is. That is why the
// fill and outline fade between the two states through a DecoratedBox rather
// than an AnimatedContainer, which would add the outline to the layout.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.focusNode,
    required this.active,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final labelStyle = Theme.of(context).textTheme.labelLarge;

    return TweenAnimationBuilder<double>(
      tween: Tween(end: active ? 1.0 : 0.0),
      duration: AppDurations.selection,
      builder: (context, activeAmount, child) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: Color.lerp(
              colorScheme.surfaceContainerLow,
              colorScheme.surfaceContainerLowest,
              activeAmount,
            ),
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: Color.lerp(
                context.appColors.outlineDim,
                colorScheme.primary,
                activeAmount,
              )!,
            ),
          ),
          child: child,
        );
      },
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s3Half,
          vertical: AppSpacing.s3,
        ),
        child: Row(
          spacing: AppSpacing.s3,
          children: [
            // The exported icon is the muted gray; active, Figma draws it dark.
            AppIcon(
              AppAssets.categoryCoursesSearch,
              size: AppIconSize.s24,
              color: active ? colorScheme.onSurface : null,
            ),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                textInputAction: TextInputAction.search,
                style: labelStyle?.copyWith(color: colorScheme.onSurface),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: AppStrings.categoryCoursesSearchHint.tr,
                  hintStyle: labelStyle?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
