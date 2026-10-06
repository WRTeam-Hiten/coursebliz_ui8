// ────────────────────────────────────────────────────────────────
// ProfileInfoCard
// White card at the top of the page: the round photo beside the name, email
// and share button, with the courses done and certificates earned under them.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/profile_constants.dart';
import '../models/profile_user.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key, required this.user});

  final ProfileUser user;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
      child: Row(
        spacing: ThemeConstants.spacing16,
        children: [
          ClipOval(
            child: Image.asset(
              user.photoAsset,
              width: ProfileConstants.photoSize,
              height: ProfileConstants.photoSize,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing8,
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
      spacing: ThemeConstants.spacing10,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing2,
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
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        shape: BoxShape.circle,
        border: Border.all(color: context.appColorExtension.outlineDim),
      ),
      child: const Padding(
        padding: EdgeInsetsDirectional.all(ThemeConstants.spacing8),
        child: HomeSvgIcon(
          AssetsConstants.myCourseShare,
          size: ThemeConstants.iconSize18,
        ),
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
      spacing: ThemeConstants.spacing16,
      children: [
        Expanded(
          child: _Stat(
            value: '${user.completedCourses}/${user.totalCourses}',
            label: LabelKeys.profileCourses.tr,
          ),
        ),
        Expanded(
          child: _Stat(
            value: '${user.certificates}',
            label: LabelKeys.profileCertificates.tr,
          ),
        ),
      ],
    );
  }
}

// A bold figure with its muted caption. Figma keeps it on one line; a larger
// text size shrinks it to its half of the row instead of overflowing.
class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        spacing: ThemeConstants.spacing4,
        children: [
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
