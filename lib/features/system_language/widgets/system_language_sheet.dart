// ────────────────────────────────────────────────────────────────
// SystemLanguageSheet
// Figma's "Select your language" bottom sheet, opened by the System Language
// row on the Profile screen: a heading (title, subtitle and a close button),
// the languages as white rows on the grey surface, and the "Apply Now" pill
// on its own bar at the foot. The language in use is drawn selected; tapping a
// row picks the other, and Apply Now closes the sheet and switches the whole
// app to it (Urdu also turns the layout right to left).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_frame.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/localization/app_translations.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/system_language/models/system_language.dart';
import 'package:foxora/features/system_language/widgets/system_language_item.dart';
import 'package:get/get.dart';

class SystemLanguageSheet extends StatefulWidget {
  const SystemLanguageSheet({super.key});

  /// Opens the sheet; completes when it is closed.
  static Future<void> show() =>
      AppBottomSheet.show<void>(const SystemLanguageSheet());

  @override
  State<SystemLanguageSheet> createState() => _SystemLanguageSheetState();
}

class _SystemLanguageSheetState extends State<SystemLanguageSheet> {
  // Figma's sheet is 520 high and holds exactly five language rows.
  static const int _figmaRowCount = 5;

  final List<SystemLanguage> _languages = SystemLanguage.supported;

  // The row that is picked; the one in use to begin with.
  late int _selected = _languages.indexWhere(
    (language) =>
        language.locale.languageCode ==
        (Get.locale ?? AppTranslations.enLocale).languageCode,
  );

  void _apply() {
    Get.back<void>();
    unawaited(AppTranslations.changeLocale(_languages[_selected].locale));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Figma's sheet is as high as its five rows need; it is one row shorter
    // for each row fewer (and taller for each more), so it never leaves an
    // empty gap or hides a row behind a scroll.
    final extraRows = _languages.length - _figmaRowCount;

    return AppSheetFrame(
      extraHeight: extraRows * (SystemLanguageItem.height + AppSpacing.s3),
      title: AppStrings.systemLanguageTitle.tr,
      subtitle: AppStrings.systemLanguageSubtitle.tr,
      body: _Body(
        languages: _languages,
        selected: _selected,
        onSelected: (index) => setState(() => _selected = index),
      ),
      action: AppPillButton(
        label: AppStrings.systemLanguageApply.tr,
        color: colorScheme.inverseSurface,
        labelColor: colorScheme.onInverseSurface,
        onTap: _apply,
      ),
    );
  }
}

// Figma's "Tab View": the page-grey surface, 16 padding, the rows 12 apart.
class _Body extends StatelessWidget {
  const _Body({
    required this.languages,
    required this.selected,
    required this.onSelected,
  });

  final List<SystemLanguage> languages;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s3,
          children: [
            for (final (index, language) in languages.indexed)
              SystemLanguageItem(
                language: language,
                isSelected: index == selected,
                onTap: () => onSelected(index),
              ),
          ],
        ),
      ),
    );
  }
}
