// ────────────────────────────────────────────────────────────────
// ProfileMenuCard
// One white card of menu rows (icon + label, the Dark Mode row also ending in
// its switch, which changes the app's theme, a row with a route opening its
// screen and a row with an action running it), a hairline between each pair.
// Rows answer taps across at least 44 high.
// Local state: the Dark Mode row's pressed state.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/commons/widgets/app_theme_wave.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/core/theme/app_theme_controller.dart';
import 'package:foxora/features/profile/models/profile_menu_action.dart';
import 'package:foxora/features/profile/models/profile_menu_item.dart';
import 'package:foxora/features/profile/models/profile_menu_section.dart';
import 'package:foxora/features/profile/widgets/profile_theme_switch.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({required this.section, super.key});

  final ProfileMenuSection section;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          for (final (index, item) in section.items.indexed) ...[
            if (index > 0) const AppHairline(),
            if (item.hasToggle)
              _ThemeMenuRow(item: item)
            else if (item.route case final route?)
              _TapMenuRow(item: item, onTap: () => Get.toNamed<void>(route))
            else if (item.action case final action?)
              _TapMenuRow(item: item, onTap: () => _run(action))
            else
              _MenuRow(item: item),
          ],
        ],
      ),
    );
  }
}

// Runs a row's [action]: the sheets other features own open through
// AppNavigator.
void _run(ProfileMenuAction action) {
  switch (action) {
    case ProfileMenuAction.billingDetails:
      unawaited(AppNavigator.showBillingDetails());
    case ProfileMenuAction.systemLanguage:
      unawaited(AppNavigator.showLanguage());
    case ProfileMenuAction.logout:
      unawaited(AppNavigator.showLogout());
    case ProfileMenuAction.demoNotice:
      showDemoNotice();
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.item, this.trailing});

  final ProfileMenuItem item;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: AppSpacing.s3,
      children: [
        AppIcon(item.iconAsset, size: AppIconSize.s24),
        Expanded(
          child: Text(
            item.labelKey.tr,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

// A row that opens a screen or a sheet: a tap anywhere on it does. Figma draws
// no pressed state on a row, so there is no ink.
class _TapMenuRow extends StatelessWidget {
  const _TapMenuRow({required this.item, required this.onTap});

  final ProfileMenuItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: AppTapTarget(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: _MenuRow(item: item),
        ),
      ),
    );
  }
}

// The whole Dark Mode row is the switch: a tap anywhere on it changes the
// app's theme. Figma draws no pressed state on the row, so there is no ink; the
// switch's thumb stretches under the finger instead. The raw pointer starts that
// at once, even on a quick tap, and a finger that drags away (a scroll) lets the
// thumb go.
class _ThemeMenuRow extends StatefulWidget {
  const _ThemeMenuRow({required this.item});

  final ProfileMenuItem item;

  @override
  State<_ThemeMenuRow> createState() => _ThemeMenuRowState();
}

class _ThemeMenuRowState extends State<_ThemeMenuRow> {
  // Where the finger went down; null while no finger is down.
  Offset? _downAt;

  // The switch, whose center the new theme spreads from.
  final GlobalKey _switchKey = GlobalKey();

  void _toggleTheme() {
    final box = _switchKey.currentContext?.findRenderObject() as RenderBox?;
    AppThemeWave.toggle(
      context,
      origin: box?.localToGlobal(box.size.center(Offset.zero)),
    );
  }

  void _setPressed(Offset? downAt) {
    if ((downAt == null) == (_downAt == null)) return;
    setState(() => _downAt = downAt);
  }

  void _onMove(PointerMoveEvent event) {
    final downAt = _downAt;
    if (downAt != null && (event.position - downAt).distance > kTouchSlop) {
      _setPressed(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    // The hit area grows round the Listener too, so a tap in the margin
    // also holds the switch's thumb.
    return AppTapTarget(
      child: Listener(
        onPointerDown: (event) => _setPressed(event.position),
        onPointerMove: _onMove,
        onPointerUp: (_) => _setPressed(null),
        onPointerCancel: (_) => _setPressed(null),
        // Rebuilds whenever the app's theme mode changes, so the switch and
        // the row's toggled state move on the tap.
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: AppThemeController.mode,
          builder: (context, _, _) {
            final isDark = AppThemeWave.isDark(context);
            return Semantics(
              toggled: isDark,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _toggleTheme,
                child: _MenuRow(
                  item: widget.item,
                  trailing: ProfileThemeSwitch(
                    key: _switchKey,
                    isDark: isDark,
                    isPressed: _downAt != null,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
