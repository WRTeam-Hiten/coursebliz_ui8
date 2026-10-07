// ────────────────────────────────────────────────────────────────
// SheetFrame
// The white bottom sheet behind Figma's "Billing Details" and "Select your
// language": a heading (title over a one-line subtitle and its divider, and a
// close button), the body in the area between, and one action on its own bar at
// the foot. 24 round at the top and as high as Figma's frame, plus the system
// navigation inset, which the bottom bar's own background covers.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';
import '../../features/home/widgets/home_content_width.dart';
import 'figma_text_theme.dart';
import 'info_divider.dart';
import 'sheet_bottom_action.dart';
import 'sheet_close_button.dart';

class SheetFrame extends StatelessWidget {
  const SheetFrame({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    required this.action,
  });

  final String title;
  final String subtitle;

  // Fills the area between the heading and the bottom bar; it scrolls itself
  // when a short screen leaves it too little room.
  final Widget body;

  // The pill on the bottom bar.
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: SizedBox(
          height: ThemeConstants.sheetHeight + bottomInset,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceBright,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(ThemeConstants.radius24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Heading(title: title, subtitle: subtitle),
                Expanded(child: body),
                SheetBottomAction(
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.shadow.withValues(
                        alpha: ThemeConstants.sheetShadowAlpha,
                      ),
                      offset: const Offset(0, -ThemeConstants.sheetShadowOffsetY),
                      blurRadius: ThemeConstants.sheetShadowBlur,
                    ),
                  ],
                  child: action,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the info and the close button 10
// apart, the close button at the top.
class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: ThemeConstants.spacing10,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: ThemeConstants.spacing4,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                // "Otehr Info": the subtitle, then Figma's divider, which
                // stretches to the text's height.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: ThemeConstants.spacing10,
                    children: [
                      Flexible(
                        child: Text(
                          subtitle,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const InfoDivider(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SheetCloseButton(),
        ],
      ),
    );
  }
}
