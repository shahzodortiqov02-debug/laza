import 'package:flutter/foundation.dart';

/// Language provider - manages app language globally
class LanguageProvider extends ChangeNotifier {
  String _languageCode = 'en';

  String get languageCode => _languageCode;

  /// Change language and notify all listeners
  void changeLanguage(String newLanguageCode) {
    if (_languageCode != newLanguageCode) {
      _languageCode = newLanguageCode;
      notifyListeners();
    }
  }

  /// Get supported languages
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'en', 'name': 'English'},
    {'code': 'uz', 'name': 'Uzbek (Ўзбек)'},
    {'code': 'kk', 'name': 'Kazakh (Қазақ)'},
    {'code': 'ru', 'name': 'Russian (Русский)'},
    {'code': 'tg', 'name': 'Tajik (Тоҷикӣ)'},
  ];

  /// Get language name by code
  static String getLanguageName(String code) {
    final language = supportedLanguages.firstWhere(
      (lang) => lang['code'] == code,
      orElse: () => {'code': 'en', 'name': 'English'},
    );
    return language['name'] ?? 'English';
  }

  /// Get language code by name
  static String getLanguageCode(String name) {
    final language = supportedLanguages.firstWhere(
      (lang) => lang['name'] == name,
      orElse: () => {'code': 'en', 'name': 'English'},
    );
    return language['code'] ?? 'en';
  }
}
