// ────────────────────────────────────────────────────────────────
// HomeFooter
// White panel closing the page: the muted "Learn, Grow ..." tagline over the
// logo and app version.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../constants/home_constants.dart';
import 'home_content_width.dart';
import 'home_footer_logo.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ColoredBox(
      color: colorScheme.surfaceContainerLowest,
      child: HomeContentWidth(
        child: Padding(
          // Figma pads the bottom by 72 so the content clears the nav bar drawn
          // over the footer; here the bar sits below the list, so it matches
          // the top padding instead.
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing16,
            vertical: ThemeConstants.spacing24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: ThemeConstants.spacing16,
            children: [
              Text(
                LabelKeys.homeFooterTagline.tr,
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Row(
                spacing: ThemeConstants.spacing8,
                children: [
                  const HomeFooterLogo(),
                  Text(
                    LabelKeys.homeFooterVersion.trParams({
                      'version': HomeConstants.appVersion,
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
