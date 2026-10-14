// ────────────────────────────────────────────────────────────────
// SystemLanguageRepository
// System Language data: the two languages the app is translated into, English
// and Urdu (Figma's other flags are not offered, as there is nothing behind
// them). Swapping in a real source only changes this file — the methods keep
// returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/translations/app_translations.dart';
import '../models/system_language.dart';

class SystemLanguageRepository {
  const SystemLanguageRepository();

  // Language names are shown as written, whatever the app's own language.
  List<SystemLanguage> getLanguages() => const [
    SystemLanguage(
      name: 'English US',
      flagAsset: AssetsConstants.systemLanguageEnglish,
      locale: AppTranslations.enLocale,
    ),
    SystemLanguage(
      name: 'Urdu',
      flagAsset: AssetsConstants.systemLanguageUrdu,
      locale: AppTranslations.urLocale,
    ),
  ];
}
