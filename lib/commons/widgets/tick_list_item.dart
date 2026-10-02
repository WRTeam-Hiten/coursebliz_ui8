// ────────────────────────────────────────────────────────────────
// TickListItem
// Figma's ticked list row: the 24px tick beside a line of body text. Shared by
// the Course Details outcomes and the Instructor Details top skills.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../core/constants/assets_constants.dart';
import '../../core/constants/theme_constants.dart';
import '../../features/home/widgets/home_svg_icon.dart';

class TickListItem extends StatelessWidget {
  const TickListItem({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ThemeConstants.spacing10,
      children: [
        const HomeSvgIcon(
          AssetsConstants.courseDetailsTick,
          size: ThemeConstants.iconSize24,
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
