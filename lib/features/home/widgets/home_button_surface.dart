// ────────────────────────────────────────────────────────────────
// HomeButtonSurface
// Figma's 8-radius button shell: a filled surface (optionally with a 1px inside
// outline) that ripples when `onTap` is given. Shared by the course cards'
// like and Enroll Now buttons and My Learning's card buttons.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeButtonSurface extends StatelessWidget {
  const HomeButtonSurface({
    super.key,
    required this.color,
    required this.padding,
    required this.child,
    this.borderColor,
    this.onTap,
  });

  final Color color;
  final EdgeInsetsGeometry padding;
  final Widget child;

  // The outline some buttons draw inside their edge (Figma's "Edit Review").
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = this.borderColor;

    return Material(
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ThemeConstants.radius8),
        side: borderColor == null
            ? BorderSide.none
            : BorderSide(color: borderColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
