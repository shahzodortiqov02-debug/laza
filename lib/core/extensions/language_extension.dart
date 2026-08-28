import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/language_provider.dart';
extension LanguageExtension on BuildContext {
  String get languageCode => read<LanguageProvider>().languageCode;
  String translate(String key) {
    return AppLocalizations.translate(key, languageCode);
  }
  void setLanguage(String languageCode) {
    read<LanguageProvider>().changeLanguage(languageCode);
  }
}