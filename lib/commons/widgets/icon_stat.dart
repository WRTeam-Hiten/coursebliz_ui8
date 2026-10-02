// ────────────────────────────────────────────────────────────────
// IconStat
// Figma's stat pair: a 48 square low-surface tile holding a 24px icon, beside
// a bold value over its name. Shared by the Course Details stats card and the
// Instructor Details About tab's stats card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/theme_constants.dart';
import '../../features/home/widgets/home_svg_icon.dart';

class IconStat extends StatelessWidget {
  const IconStat({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  final String icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing12),
            child: HomeSvgIcon(icon, size: ThemeConstants.iconSize24),
          ),
        ),
        // Each line scales down on a phone too narrow for Figma's 96 column
        // instead of being cut off.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: ThemeConstants.spacing2,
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
