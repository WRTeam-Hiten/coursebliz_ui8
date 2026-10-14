// ────────────────────────────────────────────────────────────────
// SystemLanguageSheet
// Figma's "Select your language" bottom sheet, opened by the System Language
// row on the Profile screen: a heading (title, subtitle and a close button),
// the five languages as white rows on the grey surface, and the "Apply Now"
// pill on its own bar at the foot. English US is the language in use; tapping
// a row picks another and Apply Now closes the sheet.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/sheet_frame.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_pill.dart';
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
  late int _selected = _languages.indexWhere((language) => language.isSelected);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetFrame(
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
        onTap: Get.back,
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
