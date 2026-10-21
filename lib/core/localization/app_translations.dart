import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppTranslations extends Translations {
  static const Locale enLocale = Locale('en', 'US');
  static const Locale urLocale = Locale('ur', 'PK');

  // The languages the app is translated into. Urdu is read right to left.
  static const List<Locale> supportedLocales = [enLocale, urLocale];

  static const String _localePreferenceKey = 'app_language_code';

  static Map<String, Map<String, String>> _keys = {};

  // The language the app opens in: the one picked last time, else English.
  static Locale initialLocale = enLocale;

  static Future<void> load() async {
    _keys = {
      'en_US': await _loadLanguage('en'),
      'ur_PK': await _loadLanguage('ur'),
    };
    initialLocale = await _loadSavedLocale();
  }

  // Switches the whole app to [locale] at once and remembers it for the next
  // launch.
  static Future<void> changeLocale(Locale locale) async {
    await Get.updateLocale(locale);
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(_localePreferenceKey, locale.languageCode);
    } on Exception catch (_) {
      // Not remembered (storage is blocked); the app still switches.
    }
  }

  static Future<Locale> _loadSavedLocale() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final code = preferences.getString(_localePreferenceKey);
      return supportedLocales.firstWhere(
        (locale) => locale.languageCode == code,
        orElse: () => enLocale,
      );
    } on Exception catch (_) {
      return enLocale;
    }
  }

  static Future<Map<String, String>> _loadLanguage(String code) async {
    final jsonString = await rootBundle.loadString(
      'assets/languages/$code.json',
    );
    final decoded = json.decode(jsonString) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, value.toString()));
  }

  @override
  Map<String, Map<String, String>> get keys => _keys;
}
