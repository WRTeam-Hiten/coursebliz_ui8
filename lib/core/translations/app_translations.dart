import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class AppTranslations extends Translations {
  static const Locale enLocale = Locale('en', 'US');
  static const Locale urLocale = Locale('ur', 'PK');

  static Map<String, Map<String, String>> _keys = {};

  static Future<void> load() async {
    _keys = {
      'en_US': await _loadLanguage('en'),
      'ur_PK': await _loadLanguage('ur'),
    };
  }

  static Future<Map<String, String>> _loadLanguage(String code) async {
    final String jsonString = await rootBundle.loadString(
      'assets/languages/$code.json',
    );
    final Map<String, dynamic> decoded = json.decode(jsonString);
    return decoded.map((key, value) => MapEntry(key, value.toString()));
  }

  @override
  Map<String, Map<String, String>> get keys => _keys;
}
