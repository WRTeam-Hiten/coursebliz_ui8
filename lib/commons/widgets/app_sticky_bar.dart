// ────────────────────────────────────────────────────────────────
// AppStickyBar
// Figma's "Bottom Action": the bar pinned to the foot of a page or a bottom
// sheet, holding its main action. The lowest surface (or [backgroundColor]),
// an optional 1px top line, an optional "Shadow - L" cast up over the content
// above it, and [padding] (16 all round by default) around [child], plus the
// system navigation inset below so the fill reaches the screen's bottom edge
// while the action stays clear of the gesture bar.
//
// Variants: the default page bar (a Scaffold's bottom bar), whose content is
// capped at the tablet width and centered; and `.sheet`, the foot of a bottom
// sheet, whose content spans the sheet.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/theme/app_shadows.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

enum _AppStickyBarVariant { page, sheet }

/// The bar pinned to the bottom of a page or sheet, holding its main action.
class AppStickyBar extends StatelessWidget {
  /// A page's bottom bar (an AppScaffold `bottomBar`): content capped at the
  /// tablet width and centered.
  const AppStickyBar({
    required this.child,
    super.key,
    this.showTopLine = true,
    this.showShadow = true,
    this.padding = _defaultPadding,
    this.backgroundColor,
  }) : _variant = _AppStickyBarVariant.page;

  /// The foot of a bottom sheet: content spans the sheet.
  const AppStickyBar.sheet({
    required this.child,
    super.key,
    this.showTopLine = true,
    this.showShadow = true,
    this.padding = _defaultPadding,
    this.backgroundColor,
  }) : _variant = _AppStickyBarVariant.sheet;

  static const EdgeInsetsDirectional _defaultPadding =
      EdgeInsetsDirectional.all(AppSpacing.s4);

  /// The action(s) in the bar.
  final Widget child;

  /// Whether a 1px dim outline runs along the top edge.
  final bool showTopLine;

  /// Whether the bar casts Figma's "Shadow - L" up over the content above.
  final bool showShadow;

  /// The space around [child]; the system navigation inset is added to its
  /// bottom.
  final EdgeInsetsDirectional padding;

  /// The bar's fill; null is the color scheme's `surfaceContainerLowest`.
  final Color? backgroundColor;

  final _AppStickyBarVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final content = Padding(
      padding:
          padding +
          EdgeInsetsDirectional.only(
            bottom: MediaQuery.paddingOf(context).bottom,
          ),
      child: child,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surfaceContainerLowest,
        border: showTopLine
            ? BorderDirectional(
                top: BorderSide(color: context.appColors.outlineDim),
              )
            : null,
        boxShadow: showShadow ? AppShadows.softUp(colors) : null,
      ),
      child: switch (_variant) {
        // A Scaffold offers its bottom bar the whole screen height; the bar
        // wraps its content instead.
        _AppStickyBarVariant.page => AppContentWidth(
          shrinkWrapHeight: true,
          child: content,
        ),
        _AppStickyBarVariant.sheet => content,
      },
    );
  }
}
