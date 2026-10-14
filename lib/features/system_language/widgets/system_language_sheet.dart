// ────────────────────────────────────────────────────────────────
// SystemLanguageSheet
// Figma's "Select your language" bottom sheet, opened by the System Language
// row on the Profile screen: a heading (title, subtitle and a close button),
// the languages as white rows on the grey surface, and the "Apply Now" pill
// on its own bar at the foot. The language in use is drawn selected; tapping a
// row picks the other, and Apply Now closes the sheet and switches the whole
// app to it (Urdu also turns the layout right to left).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/sheet_frame.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/translations/app_translations.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../constants/system_language_constants.dart';
import '../models/system_language.dart';
import '../repositories/data_repository.dart';
import 'system_language_item.dart';

class SystemLanguageSheet extends StatefulWidget {
  const SystemLanguageSheet({super.key});

  static void show() {
    SpringBottomSheet.show(const SystemLanguageSheet());
  }

  @override
  State<SystemLanguageSheet> createState() => _SystemLanguageSheetState();
}

class _SystemLanguageSheetState extends State<SystemLanguageSheet> {
  static const SystemLanguageRepository _repository =
      SystemLanguageRepository();

  late final List<SystemLanguage> _languages = _repository.getLanguages();

  // The row that is picked; the one in use to begin with.
  late int _selected = _languages.indexWhere(
    (language) =>
        language.locale.languageCode ==
        (Get.locale ?? AppTranslations.enLocale).languageCode,
  );

  void _apply() {
    Get.back();
    AppTranslations.changeLocale(_languages[_selected].locale);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Figma's sheet is as high as its five rows need; it is one row shorter
    // for each row fewer (and taller for each more), so it never leaves an
    // empty gap or hides a row behind a scroll.
    final extraRows = _languages.length - SystemLanguageConstants.figmaRowCount;

    return SheetFrame(
      extraHeight:
          extraRows *
          (SystemLanguageConstants.rowHeight + ThemeConstants.spacing12),
      title: LabelKeys.systemLanguageTitle.tr,
      subtitle: LabelKeys.systemLanguageSubtitle.tr,
      body: _Body(
        languages: _languages,
        selected: _selected,
        onSelected: (index) => setState(() => _selected = index),
      ),
      action: CourseDetailsPill(
        label: LabelKeys.systemLanguageApply.tr,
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
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: ThemeConstants.spacing12,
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
