// ────────────────────────────────────────────────────────────────
// AppScaffold
// The shell of a standard routed page: an optional [topBar] pinned at the top
// (an AppTopBar, or a status-bar strip above a cover), the [body] filling the
// rest, and an optional sticky [bottomBar] (an AppStickyBar) at the foot. The
// page sits on Primary/Fixed unless told otherwise.
//
// The status bar is transparent so the top bar's fill runs under it; its icons
// are dark on a light theme and light on a dark one (the top bar is the
// lowest surface in both), or whatever [overlayStyle] says on a page whose top
// is colored the same in both themes.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// A routed page: pinned [topBar], [body] and sticky [bottomBar] on the page
/// background, with a transparent status bar.
class AppScaffold extends StatelessWidget {
  /// Builds the page; only [body] is required.
  const AppScaffold({
    required this.body,
    super.key,
    this.topBar,
    this.bottomBar,
    this.backgroundColor,
    this.overlayStyle,
    this.resizeToAvoidBottomInset = true,
  });

  /// What fills the page under [topBar] and above [bottomBar]; usually an
  /// AppScrollBody.
  final Widget body;

  /// Pinned above [body], full width (e.g. an AppTopBar). Null: [body]
  /// starts at the top of the screen.
  final Widget? topBar;

  /// Pinned to the bottom (e.g. an AppStickyBar). It pads for the system
  /// navigation inset itself, which is then removed from [body].
  final Widget? bottomBar;

  /// The page background; null is the color scheme's `primaryFixed`.
  final Color? backgroundColor;

  /// The status-bar icons' style; null follows the theme (dark icons on a
  /// light theme, light icons on a dark one). The status bar itself is always
  /// transparent.
  final SystemUiOverlayStyle? overlayStyle;

  /// Whether [body] shrinks to stay above the on-screen keyboard.
  final bool resizeToAvoidBottomInset;

  @override
  Widget build(BuildContext context) {
    final style =
        overlayStyle ??
        (context.isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark);
    final topBar = this.topBar;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: style.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: backgroundColor ?? context.colors.primaryFixed,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        bottomNavigationBar: bottomBar,
        body: topBar == null
            ? body
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  topBar,
                  Expanded(child: body),
                ],
              ),
      ),
    );
  }
}
