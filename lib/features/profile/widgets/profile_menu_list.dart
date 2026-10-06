// ────────────────────────────────────────────────────────────────
// ProfileMenuList
// The menu cards stacked 12 apart on a 16 gutter, closed by the app name and
// version.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/constants/home_constants.dart';
import '../models/profile_menu_section.dart';
import 'profile_menu_card.dart';

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({super.key, required this.sections});

  final List<ProfileMenuSection> sections;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          for (final section in sections) ProfileMenuCard(section: section),
          const _VersionFooter(),
        ],
      ),
    );
  }
}

class _VersionFooter extends StatelessWidget {
  const _VersionFooter();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: ThemeConstants.spacing16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: ThemeConstants.spacing8,
        children: [
          Text(LabelKeys.profileAppName.tr, style: style),
          Text(HomeConstants.appVersion, style: style),
        ],
      ),
    );
  }
}
