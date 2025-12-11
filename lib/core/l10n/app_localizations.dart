import 'package:flutter/material.dart';

/// Базовый класс для локализации
/// В будущем можно использовать easy_localization или flutter_localizations
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // Общие
  String get appName => _getString('appName');
  String get loading => _getString('loading');
  String get error => _getString('error');
  String get retry => _getString('retry');
  String get cancel => _getString('cancel');
  String get save => _getString('save');

  // Навигация
  String get home => _getString('home');
  String get allGames => _getString('allGames');
  String get leaderboard => _getString('leaderboard');
  String get menu => _getString('menu');

  // Навыки
  String get logic => _getString('logic');
  String get memory => _getString('memory');
  String get attention => _getString('attention');
  String get creativity => _getString('creativity');

  String _getString(String key) {
    // TODO: Реализовать загрузку строк из JSON файлов
    // Пока возвращаем русские строки по умолчанию
    final strings = _getStrings(locale);
    return strings[key] ?? key;
  }

  Map<String, String> _getStrings(Locale locale) {
    if (locale.languageCode == 'en') {
      return _englishStrings;
    }
    return _russianStrings;
  }

  static const Map<String, String> _russianStrings = {
    'appName': 'Brain Training',
    'loading': 'Загрузка...',
    'error': 'Ошибка',
    'retry': 'Повторить',
    'cancel': 'Отмена',
    'save': 'Сохранить',
    'home': 'Главная',
    'allGames': 'Все игры',
    'leaderboard': 'Рейтинг',
    'menu': 'Меню',
    'logic': 'Логика',
    'memory': 'Память',
    'attention': 'Внимание',
    'creativity': 'Креативность',
  };

  static const Map<String, String> _englishStrings = {
    'appName': 'Brain Training',
    'loading': 'Loading...',
    'error': 'Error',
    'retry': 'Retry',
    'cancel': 'Cancel',
    'save': 'Save',
    'home': 'Home',
    'allGames': 'All Games',
    'leaderboard': 'Leaderboard',
    'menu': 'Menu',
    'logic': 'Logic',
    'memory': 'Memory',
    'attention': 'Attention',
    'creativity': 'Creativity',
  };
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
