// ────────────────────────────────────────────────────────────────
// AppIconStat
// Figma's stat pair: a 48 square low-surface tile holding a 24px icon, beside
// a bold value over its name. Shared by the Course Details stats card and the
// Instructor Details About tab's stats card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// An icon over a value and its label (the course stats tiles).
class AppIconStat extends StatelessWidget {
  /// Shows [icon], [value] and [label].
  const AppIconStat({
    required this.icon,
    required this.value,
    required this.label,
    super.key,
  });

  /// The SVG asset path.
  final String icon;

  /// The figure (already formatted).
  final String value;

  /// What the figure counts (already translated).
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: AppSpacing.s3,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s3),
            child: AppIcon(icon, size: AppIconSize.s24),
          ),
        ),
        // Each line scales down on a phone too narrow for Figma's 96 column
        // instead of being cut off.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sHalf,
            children: [
              _ScaleDownText(
                value,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              _ScaleDownText(
                label,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScaleDownText extends StatelessWidget {
  const _ScaleDownText(this.text, {required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(text, maxLines: 1, style: style),
    );
  }
}
