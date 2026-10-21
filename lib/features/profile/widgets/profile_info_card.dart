// ────────────────────────────────────────────────────────────────
// ProfileInfoCard
// White card at the top of the page: the round photo beside the name, email
// and share button, with the courses done and certificates earned under them.
// Sharing is a demo action (a tap shows the demo notice).
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_round_button.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/profile/constants/profile_constants.dart';
import 'package:foxora/features/profile/models/profile_user.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/tap_feedback.dart';
import 'package:get/get.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({required this.user, super.key});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        spacing: AppSpacing.s4,
        children: [
          ClipOval(
            child: AppImage(
              user.photoAsset,
              width: ProfileConstants.photoSize,
              height: ProfileConstants.photoSize,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s2,
              children: [
                _Details(name: user.name, email: user.email),
                _Stats(user: user),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.name, required this.email});

  final String name;
  final String email;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s2Half,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sHalf,
            children: [
              // Figma has room for one line; a larger text size or a longer
              // name wraps onto a second one rather than being cut off.
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const _ShareButton(),
      ],
    );
  }
}

// Figma's 34 circle: the 18 icon with 8 around it, the 1 border drawn inside
// that padding (a DecoratedBox's border takes no layout space).
class _ShareButton extends StatelessWidget {
  const _ShareButton();

  @override
  Widget build(BuildContext context) {
    return AppRoundButton(
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      borderColor: context.appColors.outlineDim,
      padding: AppSpacing.s2,
      onTap: showDemoNotice,
      semanticLabel: AppStrings.commonShare.tr,
      child: const AppIcon(
        AppAssets.myCourseShare,
        size: AppIconSize.s18,
      ),
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.user});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.s4,
      children: [
        Expanded(
          child: _Stat(
            value: '${user.completedCourses}/${user.totalCourses}',
            label: AppStrings.profileCourses.tr,
          ),
        ),
        Expanded(
          child: _Stat(
            value: '${user.certificates}',
            label: AppStrings.profileCertificates.tr,
          ),
        ),
      ],
    );
  }
}

// A bold figure with its muted caption on one line; a caption with no room
// left ends in an ellipsis.
class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      spacing: AppSpacing.s1,
      children: [
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(color: colorScheme.onSurface),
        ),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
