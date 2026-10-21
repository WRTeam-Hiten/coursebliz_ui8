// ────────────────────────────────────────────────────────────────
// AppStatusBarStrip
// Figma's bright-surface strip above the player. It is only the space for
// the system status bar (Figma's own 9:41 clock and battery are the
// device's), and it stays put while the page scrolls under it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_layout.dart';
import 'package:foxora/utils/screen_size.dart';

/// The bar of surface color that covers the status bar above a pinned header.
class AppStatusBarStrip extends StatelessWidget {
  /// Draws the strip.
  const AppStatusBarStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceBright,
      child: SizedBox(
        width: double.infinity,
        height: ScreenSize.topInset(
          context,
          AppLayout.statusBarMinHeight,
        ),
      ),
    );
  }
}
