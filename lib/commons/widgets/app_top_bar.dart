// ────────────────────────────────────────────────────────────────
// AppTopBar
// The header of a pushed screen, pinned above its body: status-bar space >
// app bar (round back button, a bold one-line title, an optional trailing
// widget). The bar is at least [AppLayout.appBarHeight] tall (12 around the
// 40 back button) and grows with very large text instead of clipping it; a
// title too long for the row ends in an ellipsis. The back button answers taps
// across 44 × 44 without growing.
//
// Variants: the default white bar on the lowest surface, and `.bare`, the back
// button alone straight on the page (no fill, no title), as on the brand-blue
// streak celebration.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_back_arrow.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_icon_button.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/screen_size.dart';
import 'package:get/get.dart';

enum _AppTopBarVariant { standard, bare }

/// The pinned header of a pushed screen: status-bar space, then a round back
/// button, a title and an optional [trailing] widget.
class AppTopBar extends StatelessWidget {
  /// The white bar on the lowest surface with a back button and [title].
  const AppTopBar({
    required String this.title,
    super.key,
    this.trailing,
    this.onBack,
    this.height = AppLayout.appBarHeight,
  }) : _variant = _AppTopBarVariant.standard;

  /// The back button alone, straight on the page: no fill and no title. The
  /// button is filled with the lowest surface so it stands out on a colored
  /// page.
  const AppTopBar.bare({
    super.key,
    this.trailing,
    this.onBack,
    this.height = AppLayout.appBarHeight,
  }) : title = null,
       _variant = _AppTopBarVariant.bare;

  /// The title, already translated by the screen. One line; a title too long
  /// for the row ends in an ellipsis.
  final String? title;

  /// Drawn at the end of the row, 16 after the title (e.g. a filter icon).
  /// Give a small control an `AppTapTarget` so it answers taps across 44.
  final Widget? trailing;

  /// What the back button does; null goes back one route (`Get.back`).
  final VoidCallback? onBack;

  /// The least height of the bar below the status-bar space; it grows only
  /// when very large text needs more.
  final double height;

  final _AppTopBarVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isBare = _variant == _AppTopBarVariant.bare;
    final title = this.title;
    final trailing = this.trailing;

    final bar = Padding(
      padding: EdgeInsetsDirectional.only(
        top: ScreenSize.topInset(context, AppLayout.statusBarMinHeight),
      ),
      child: AppContentWidth(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: height),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.s4,
            ),
            child: Row(
              spacing: AppSpacing.s4,
              children: [
                AppTapTarget(
                  child: AppIconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: onBack ?? Get.back<void>,
                    color: isBare ? colors.surfaceContainerLowest : null,
                    child: const AppBackArrow(),
                  ),
                ),
                Expanded(
                  child: title == null
                      ? const SizedBox.shrink()
                      : Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.titleMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );

    return isBare
        ? bar
        : ColoredBox(color: colors.surfaceContainerLowest, child: bar);
  }
}
