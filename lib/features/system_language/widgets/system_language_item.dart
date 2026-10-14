// ────────────────────────────────────────────────────────────────
// SystemLanguageItem
// Figma's "Langauge Item": a white radius-12 row of the round flag, the
// language's name and the 24 radio (filled brand disc for the language in
// use, grey ring for the rest), 16 padding and 12 apart (56 high). Tapping
// the row picks that language.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../models/system_language.dart';

class SystemLanguageItem extends StatelessWidget {
  const SystemLanguageItem({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  final SystemLanguage language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: SpringPress.builder(
        pressedScale: ThemeConstants.pressScaleWide,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
            child: Row(
              spacing: ThemeConstants.spacing12,
              children: [
                Image.asset(
                  language.flagAsset,
                  width: ThemeConstants.iconSize24,
                  height: ThemeConstants.iconSize24,
                  // The 128px export is scaled well down to 24.
                  filterQuality: FilterQuality.medium,
                ),
                Expanded(
                  child: Text(
                    language.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                HomeSvgIcon(
                  isSelected
                      ? AssetsConstants.checkoutRadioSelected
                      : AssetsConstants.checkoutRadio,
                  size: ThemeConstants.iconSize24,
                ),
              ],
            ),
          ),
        ),
        builder: (context, pressAmount, ink) => Material(
          color: SpringPress.pressedFill(
            theme.colorScheme.surfaceBright,
            pressAmount,
          ),
          animationDuration: Duration.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConstants.radius12),
          ),
          clipBehavior: Clip.antiAlias,
          child: ink,
        ),
      ),
    );
  }
}
