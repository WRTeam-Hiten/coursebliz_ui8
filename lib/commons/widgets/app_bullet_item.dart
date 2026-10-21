// ────────────────────────────────────────────────────────────────
// AppBulletItem
// Figma's ticked list row: the 24px tick beside a line of body text. Shared by
// the Course Details outcomes and the Instructor Details top skills.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A tick icon followed by a line of text (Figma's "What you'll learn" items).
class AppBulletItem extends StatelessWidget {
  /// Shows [text] after the tick.
  const AppBulletItem({required this.text, super.key});

  /// The item text (already translated).
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s2Half,
      children: [
        const AppIcon(
          AppAssets.courseDetailsTick,
          size: AppIconSize.s24,
        ),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}
