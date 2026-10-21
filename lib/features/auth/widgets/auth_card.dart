// ────────────────────────────────────────────────────────────────
// AuthCard
// The white, 24-round card of the sign-in screens: an optional [header]
// (an illustration) 24 above the centered title and subtitle (6 apart), then
// [children] 24 below them, all stretched to the card's width.
// Variants: the default form card (24 top, 16 sides and bottom) and
// `.message` (24 top and bottom), for a card that ends in text.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// The white card of a sign-in screen: title, subtitle and content.
class AuthCard extends StatelessWidget {
  /// A form card: 24 at the top, 16 at the sides and the bottom.
  const AuthCard({
    required this.title,
    required this.subtitle,
    required this.children,
    super.key,
    this.header,
  }) : _padding = const EdgeInsetsDirectional.fromSTEB(
         AppSpacing.s4,
         AppSpacing.s6,
         AppSpacing.s4,
         AppSpacing.s4,
       );

  /// A card that ends in text: 24 at the top and the bottom.
  const AuthCard.message({
    required this.title,
    required this.subtitle,
    required this.children,
    super.key,
    this.header,
  }) : _padding = const EdgeInsetsDirectional.symmetric(
         horizontal: AppSpacing.s4,
         vertical: AppSpacing.s6,
       );

  /// The heading (already translated).
  final String title;

  /// The line under the heading (already translated).
  final String subtitle;

  /// The card's content under the heading.
  final List<Widget> children;

  /// Drawn above the heading (an illustration); null draws nothing.
  final Widget? header;

  final EdgeInsetsDirectional _padding;

  // Figma's subtitle tracking.
  static const double _subtitleLetterSpacing = 0.25;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final header = this.header;

    return Container(
      padding: _padding,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header, const AppGap.s6()],
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          const AppGap.s1Half(),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              letterSpacing: _subtitleLetterSpacing,
            ),
          ),
          const AppGap.s6(),
          ...children,
        ],
      ),
    );
  }
}
