// ────────────────────────────────────────────────────────────────
// SystemLanguageRepository
// Dummy System Language data, taken from the Figma design. Swapping in a real
// source only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../models/system_language.dart';

class SystemLanguageRepository {
  const SystemLanguageRepository();

  // Language names are shown as written, whatever the app's own language.
  List<SystemLanguage> getLanguages() => const [
    SystemLanguage(
      name: 'French',
      flagAsset: AssetsConstants.systemLanguageFrench,
    ),
    SystemLanguage(
      name: 'English US',
      flagAsset: AssetsConstants.systemLanguageEnglish,
      isSelected: true,
    ),
    SystemLanguage(
      name: 'Chinese',
      flagAsset: AssetsConstants.systemLanguageChinese,
    ),
    SystemLanguage(
      name: 'German',
      flagAsset: AssetsConstants.systemLanguageGerman,
    ),
    SystemLanguage(
      name: 'Hindi',
      flagAsset: AssetsConstants.systemLanguageHindi,
    ),
  ];
}
