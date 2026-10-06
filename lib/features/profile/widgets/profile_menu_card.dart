// ────────────────────────────────────────────────────────────────
// ProfileMenuCard
// One white card of menu rows (icon + label, the Dark Mode row also ending in
// its switch, which changes the app's theme), a hairline between each pair.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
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
            _MenuRow(item: item),
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.item});

  final ProfileMenuItem item;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final row = Row(
      spacing: ThemeConstants.spacing12,
      children: [
        HomeSvgIcon(item.iconAsset, size: ThemeConstants.iconSize24),
        Expanded(
          child: Text(
            item.labelKey.tr,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: colorScheme.onSurface),
          ),
        ),
        if (item.hasToggle) const ProfileThemeSwitch(),
      ],
    );
    if (!item.hasToggle) return row;

    // The whole Dark Mode row is the switch: a tap anywhere on it changes the
    // app's theme. The ink sits inside the card, over its white fill.
    return Semantics(
      toggled: ProfileThemeSwitch.isDark(context),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(ThemeConstants.radius8),
          onTap: () => ProfileThemeSwitch.toggle(context),
          child: row,
        ),
      ),
    );
  }
}
