// ────────────────────────────────────────────────────────────────
// SystemLanguageSheet
// Figma's "Select your language" bottom sheet, opened by the System Language
// row on the Profile screen: a heading (title, subtitle and a close button),
// the five languages as white rows on the grey surface, and the "Apply Now"
// pill on its own bar at the foot. Drawn static, as in Figma, apart from the
// close button: English US is the language in use.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/sheet_frame.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../models/system_language.dart';
import '../repositories/data_repository.dart';
import 'system_language_item.dart';

class SystemLanguageSheet extends StatelessWidget {
  const SystemLanguageSheet({super.key});

  static const SystemLanguageRepository _repository =
      SystemLanguageRepository();

  static void show() {
    Get.bottomSheet(
      const SystemLanguageSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetFrame(
      title: LabelKeys.systemLanguageTitle.tr,
      subtitle: LabelKeys.systemLanguageSubtitle.tr,
      body: _Body(languages: _repository.getLanguages()),
      action: CourseDetailsPill(
        label: LabelKeys.systemLanguageApply.tr,
        color: colorScheme.inverseSurface,
        labelColor: colorScheme.onInverseSurface,
      ),
    );
  }
}

// Figma's "Tab View": the page-grey surface, 16 padding, the rows 12 apart.
class _Body extends StatelessWidget {
  const _Body({required this.languages});

  final List<SystemLanguage> languages;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
          children: [
            for (final language in languages)
              SystemLanguageItem(language: language),
          ],
        ),
      ),
    );
  }
}
