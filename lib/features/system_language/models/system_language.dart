import 'package:flutter/widgets.dart';

// One row of the System Language sheet: the language's name, its round flag
// and the app locale it switches to.
class SystemLanguage {
  const SystemLanguage({
    required this.name,
    required this.flagAsset,
    required this.locale,
  });

  final String name;
  final String flagAsset;
  final Locale locale;
}
