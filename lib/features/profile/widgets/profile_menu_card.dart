// ────────────────────────────────────────────────────────────────
// ProfileMenuCard
// One white card of menu rows (icon + label, the Dark Mode row also ending in
// its switch, which changes the app's theme, and a row with a route opening
// its screen), a hairline between each pair.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/theme_wave.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/profile_menu_item.dart';
import '../models/profile_menu_section.dart';
import 'profile_theme_switch.dart';

class ProfileMenuCard extends StatelessWidget {
  const ProfileMenuCard({super.key, required this.section});

  final ProfileMenuSection section;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing16,
        children: [
          for (final (index, item) in section.items.indexed) ...[
            if (index > 0) const Hairline(),
            if (item.hasToggle)
              _ThemeMenuRow(item: item)
            else if (item.route case final route?)
              _TapMenuRow(item: item, onTap: () => Get.toNamed(route))
            else if (item.onTap case final onTap?)
              _TapMenuRow(item: item, onTap: onTap)
            else
              _MenuRow(item: item),
          ],
        ],
      ),
    );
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
      spacing: ThemeConstants.spacing12,
      children: [
        HomeSvgIcon(item.iconAsset, size: ThemeConstants.iconSize24),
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
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: _MenuRow(item: item),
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
    ThemeWave.toggle(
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
    return Listener(
      onPointerDown: (event) => _setPressed(event.position),
      onPointerMove: _onMove,
      onPointerUp: (_) => _setPressed(null),
      onPointerCancel: (_) => _setPressed(null),
      child: ThemeModeBuilder(
        builder: (context, dark) => Semantics(
          toggled: dark,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _toggleTheme,
            child: _MenuRow(
              item: widget.item,
              trailing: ProfileThemeSwitch(
                key: _switchKey,
                dark: dark,
                pressed: _downAt != null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
