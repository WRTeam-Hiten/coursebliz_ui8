// ────────────────────────────────────────────────────────────────
// HomeFooter
// White panel closing the page: the muted "Learn, Grow ..." tagline over the
// logo and app version.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/core/config/app_config.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/widgets/home_footer_logo.dart';
import 'package:get/get.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: colorScheme.surfaceContainerLowest,
      child: AppContentWidth(
        child: Padding(
          // Figma pads the bottom by 72 so the content clears the nav bar drawn
          // over the footer; here the bar sits below the list, so it matches
          // the top padding instead.
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s4,
            vertical: AppSpacing.s6,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s4,
            children: [
              Text(
                AppStrings.homeFooterTagline.tr,
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Row(
                spacing: AppSpacing.s2,
                children: [
                  const HomeFooterLogo(),
                  Text(
                    AppStrings.homeFooterVersion.trParams({
                      'version': AppConfig.displayedAppVersion,
                    }),
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
