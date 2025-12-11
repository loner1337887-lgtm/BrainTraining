import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/l10n/translations.dart';

/// Сервис для управления языком приложения
class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'app_language';
  
  String _currentLanguage = 'en';
  Map<String, String> _translations = {};

  String get currentLanguage => _currentLanguage;
  
  LanguageService() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString(_languageKey) ?? 'en';
    _translations = Translations.getTranslations(_currentLanguage);
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    if (_currentLanguage == languageCode) return;
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
    _currentLanguage = languageCode;
    _translations = Translations.getTranslations(languageCode);
    notifyListeners();
  }

  String translate(String key) {
    return _translations[key] ?? key;
  }

  /// Сокращенный метод для перевода
  String tr(String key) => translate(key);
}

/// Глобальный экземпляр сервиса языка
final languageService = LanguageService();

/// Функция для быстрого доступа к переводам
String tr(String key) => languageService.translate(key);

