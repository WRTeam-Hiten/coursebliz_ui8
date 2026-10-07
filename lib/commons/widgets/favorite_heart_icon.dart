// ────────────────────────────────────────────────────────────────
// FavoriteHeartIcon
// The heart on a course's like button: the outline Figma draws, or a red filled
// heart once the course is a favorite, popping in when it changes. Tapping is
// left to the button around it (see FavoritesController.toggle).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/assets_constants.dart';
import '../../core/constants/label_keys.dart';
import '../../core/constants/theme_constants.dart';
import '../../features/favorite_courses/controllers/favorites_controller.dart';
import '../../features/home/widgets/home_svg_icon.dart';

class FavoriteHeartIcon extends StatelessWidget {
  const FavoriteHeartIcon({super.key, required this.favoriteKey});

  final String favoriteKey;

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesController.to;
    final colorScheme = Theme.of(context).colorScheme;

    return Obx(() {
      final isFavorite = favorites.isFavorite(favoriteKey);

      // Read out by the button around it, which names what a tap will do.
      return Semantics(
        label:
            (isFavorite ? LabelKeys.favoriteRemove : LabelKeys.favoriteAdd).tr,
        child: AnimatedSwitcher(
          duration: ThemeConstants.selectionDuration,
          switchInCurve: ThemeConstants.popCurve,
          transitionBuilder: (child, animation) =>
              ScaleTransition(scale: animation, child: child),
          child: isFavorite
              ? HomeSvgIcon(
                  AssetsConstants.homeHeartFilled,
                  key: const ValueKey(true),
                  size: ThemeConstants.iconSize18,
                  color: colorScheme.error,
                )
              : const HomeSvgIcon(
                  AssetsConstants.homeHeart,
                  key: ValueKey(false),
                  size: ThemeConstants.iconSize18,
                ),
        ),
      );
    });
  }
}
