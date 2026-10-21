// ────────────────────────────────────────────────────────────────
// ProfileMenuList
// The menu cards stacked 12 apart on a 16 gutter, closed by the app name and
// version.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/config/app_config.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/profile/models/profile_menu_section.dart';
import 'package:foxora/features/profile/widgets/profile_menu_card.dart';
import 'package:get/get.dart';

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({required this.sections, super.key});

  final List<ProfileMenuSection> sections;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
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
        vertical: AppSpacing.s4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.s2,
        children: [
          Text(AppStrings.profileAppName.tr, style: style),
          Text(AppConfig.displayedAppVersion, style: style),
        ],
      ),
    );
  }
}
