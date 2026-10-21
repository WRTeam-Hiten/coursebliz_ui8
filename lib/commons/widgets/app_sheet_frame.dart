// ────────────────────────────────────────────────────────────────
// AppSheetFrame
// The white bottom sheet behind Figma's "Billing Details" and "Select your
// language": a heading (title over a one-line subtitle and its divider, and a
// close button), the body in the area between, and one action on its own bar at
// the foot. 24 round at the top and as high as Figma's frame, plus the system
// navigation inset, which the bottom bar's own background covers.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_info_divider.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// The white bottom sheet with a heading, a body and an action bar.
class AppSheetFrame extends StatelessWidget {
  /// A sheet titled [title] with [body] and [action].
  const AppSheetFrame({
    required this.title,
    required this.subtitle,
    required this.body,
    required this.action,
    super.key,
    this.extraHeight = 0,
  });

  /// The heading title (already translated).
  final String title;

  /// The line under the title (already translated).
  final String subtitle;

  /// Fills the area between the heading and the bottom bar; it scrolls itself
  /// when a short screen leaves it too little room.
  final Widget body;

  /// The pill on the bottom bar.
  final Widget action;

  /// Height added to Figma's 520 (taken from it when negative) when the body
  /// has more (or less) in it than the frame drew, so nothing is left to scroll
  /// to and no gap is left empty.
  final double extraHeight;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return AppContentWidth(
      shrinkWrapHeight: true,
      child: SizedBox(
        height: AppLayout.sheetHeight + extraHeight + bottomInset,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceBright,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.xxl),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Heading(title: title, subtitle: subtitle),
              Expanded(child: body),
              AppSheetBottomAction(
                boxShadow: AppSheetBottomAction.softShadow(colorScheme),
                child: action,
              ),
            ],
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
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.s1,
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
                    spacing: AppSpacing.s2Half,
                    children: [
                      Flexible(
                        child: Text(
                          subtitle,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const AppInfoDivider(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}
