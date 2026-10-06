// ────────────────────────────────────────────────────────────────
// CategoryCoursesSearchBar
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
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_svg_icon.dart';
import 'category_courses_back_arrow.dart';
import 'category_courses_icon_button.dart';

class CategoryCoursesSearchBar extends StatelessWidget {
  const CategoryCoursesSearchBar({
    super.key,
    this.filterPadding = ThemeConstants.spacing8,
    this.controller,
    this.focusNode,
    this.active = false,
    this.onBack,
    this.onFilterPressed,
  });

  final double filterPadding;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool active;

  // Non-null adds the back button before the field.
  final VoidCallback? onBack;

  // What the round filter button opens (null: it does nothing yet).
  final VoidCallback? onFilterPressed;

  // The field's place in the row is keyed so it keeps its focus and text when
  // the back button appears beside it.
  static const _fieldKey = ValueKey('search-field');

  @override
  Widget build(BuildContext context) {
    final onBack = this.onBack;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: ThemeConstants.spacing16,
        top: onBack == null ? 0 : ThemeConstants.spacing16,
        end: ThemeConstants.spacing16,
        bottom: ThemeConstants.spacing16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: onBack == null
            ? ThemeConstants.spacing12
            : ThemeConstants.spacing16,
        children: [
          if (onBack != null)
            CategoryCoursesIconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: onBack,
              child: const CategoryCoursesBackArrow(),
            ),
          Expanded(
            key: _fieldKey,
            child: _SearchField(
              controller: controller,
              focusNode: focusNode,
              active: active,
            ),
          ),
          CategoryCoursesIconButton(
            tooltip: LabelKeys.categoryCoursesFilter.tr,
            onPressed: onFilterPressed,
            padding: filterPadding,
            child: const HomeSvgIcon(
              AssetsConstants.categoryCoursesFilter,
              size: ThemeConstants.iconSize24,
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
      duration: ThemeConstants.selectionDuration,
      builder: (context, activeAmount, child) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: Color.lerp(
              colorScheme.surfaceContainerLow,
              colorScheme.surfaceContainerLowest,
              activeAmount,
            ),
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
            border: Border.all(
              color: Color.lerp(
                context.appColorExtension.outlineDim,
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
          horizontal: ThemeConstants.spacing14,
          vertical: ThemeConstants.spacing12,
        ),
        child: Row(
          spacing: ThemeConstants.spacing12,
          children: [
            // The exported icon is the muted gray; active, Figma draws it dark.
            HomeSvgIcon(
              AssetsConstants.categoryCoursesSearch,
              size: ThemeConstants.iconSize24,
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
                  hintText: LabelKeys.categoryCoursesSearchHint.tr,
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
