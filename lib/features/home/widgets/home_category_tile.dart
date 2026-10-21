// ────────────────────────────────────────────────────────────────
// HomeCategoryTile
// One tile of the category grid: the category's name at the top and its icon
// (which drops in, see HomeIconDrop) at the bottom end, on the low surface.
// The tile fills the height its row gives it, so the icons of a row line up
// whatever their names wrap to. A tap opens the category's courses.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/routes/app_navigator.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_category.dart';
import 'package:foxora/features/home/widgets/home_icon_drop.dart';

class HomeCategoryTile extends StatelessWidget {
  const HomeCategoryTile({
    required this.category,
    required this.padding,
    super.key,
  });

  final HomeCategory category;

  /// The space round the name and icon (Figma's 12, less on a narrow phone).
  final double padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppRadius.mdPlus),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => AppNavigator.openCategory(category.id),
        child: Padding(
          padding: EdgeInsetsDirectional.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: HomeConstants.categoryTileIconGap,
            children: [
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    category.name,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              HomeIconDrop(
                child: AppIcon(category.iconAsset, size: AppIconSize.s24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
