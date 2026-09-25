// ────────────────────────────────────────────────────────────────
// HomeContentWidth
// Centers content and stops it growing past the tablet max width, while
// the section's own background keeps running edge to edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';

class HomeContentWidth extends StatelessWidget {
  const HomeContentWidth({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: ThemeConstants.contentMaxWidth,
        ),
        child: child,
      ),
    );
  }
}
