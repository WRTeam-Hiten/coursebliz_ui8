// ────────────────────────────────────────────────────────────────
// SystemLanguageItem
// Figma's "Langauge Item": a white radius-12 row of the round flag, the
// language's name and the 24 radio (filled brand disc for the language in
// use, grey ring for the rest), 16 padding and 12 apart (56 high). Tapping
// the row picks that language; it squeezes while held.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_image.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/system_language/models/system_language.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

class SystemLanguageItem extends StatelessWidget {
  const SystemLanguageItem({
    required this.language,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  /// One row's height: 16 padding around the 24 flag and radio.
  static const double height = 56;

  final SystemLanguage language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return AppTapSurface.radio(
      selected: isSelected,
      onTap: onTap,
      fill: colors.surfaceBright,
      borderRadius: BorderRadius.circular(AppRadius.md),
      pressScale: AppMotion.pressScaleWide,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: Row(
          spacing: AppSpacing.s3,
          children: [
            AppImage(
              language.flagAsset,
              width: AppIconSize.s24,
              height: AppIconSize.s24,
            ),
            Expanded(
              child: Text(
                language.name,
                // The name is written in its own language and script.
                locale: language.locale,
                style: context.text.titleSmall?.copyWith(
                  color: colors.onSurface,
                ),
              ),
            ),
            AppIcon(
              isSelected
                  ? AppAssets.checkoutRadioSelected
                  : AppAssets.checkoutRadio,
              size: AppIconSize.s24,
            ),
          ],
        ),
      ),
    );
  }
}
