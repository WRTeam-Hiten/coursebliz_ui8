// ────────────────────────────────────────────────────────────────
// SystemLanguage
// One row of the System Language sheet: the language's name, written in that
// language (so a reader finds their own whatever the app is set to), its round
// flag and the app locale it switches to. [supported] lists the languages the
// app is translated into (AppTranslations.supportedLocales), in display order.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/widgets.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/localization/app_translations.dart';

@immutable
class SystemLanguage {
  const SystemLanguage({
    required this.name,
    required this.flagAsset,
    required this.locale,
  });

  /// The languages the app offers, one per translation it ships.
  static const List<SystemLanguage> supported = [
    SystemLanguage(
      name: 'English US',
      flagAsset: AppAssets.systemLanguageEnglish,
      locale: AppTranslations.enLocale,
    ),
    SystemLanguage(
      name: 'اردو',
      flagAsset: AppAssets.systemLanguageUrdu,
      locale: AppTranslations.urLocale,
    ),
  ];

  /// The language's own name for itself.
  final String name;
  final String flagAsset;
  final Locale locale;

  SystemLanguage copyWith({String? name, String? flagAsset, Locale? locale}) =>
      SystemLanguage(
        name: name ?? this.name,
        flagAsset: flagAsset ?? this.flagAsset,
        locale: locale ?? this.locale,
      );

  @override
  bool operator ==(Object other) =>
      other is SystemLanguage &&
      other.name == name &&
      other.flagAsset == flagAsset &&
      other.locale == locale;

  @override
  int get hashCode => Object.hash(name, flagAsset, locale);
}
