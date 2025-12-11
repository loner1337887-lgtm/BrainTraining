import 'package:shared_preferences/shared_preferences.dart';

/// Сервис для отслеживания статистики пользователя
class UserStatsService {
  static const String _firstLaunchKey = 'first_launch_date';
  static const String _lastVisitKey = 'last_visit_date';
  static const String _streakKey = 'days_streak';
  static const String _gamesPlayedKey = 'games_played';
  static const String _totalScoreKey = 'total_score';
  
  /// Инициализация - вызывается при первом запуске
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final firstLaunch = prefs.getString(_firstLaunchKey);
    
    if (firstLaunch == null) {
      // Первый запуск приложения
      final now = DateTime.now();
      await prefs.setString(_firstLaunchKey, now.toIso8601String());
      await prefs.setString(_lastVisitKey, now.toIso8601String());
      await prefs.setInt(_streakKey, 1);
    } else {
      // Проверяем streak
      await _updateStreak();
    }
  }
  
  /// Обновление streak при входе
  static Future<void> _updateStreak() async {
    final prefs = await SharedPreferences.getInstance();
    final lastVisitStr = prefs.getString(_lastVisitKey);
    
    if (lastVisitStr != null) {
      final lastVisit = DateTime.parse(lastVisitStr);
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final lastDay = DateTime(lastVisit.year, lastVisit.month, lastVisit.day);
      
      final difference = today.difference(lastDay).inDays;
      
      if (difference == 1) {
        // Вчера был - streak продолжается
        final currentStreak = prefs.getInt(_streakKey) ?? 0;
        await prefs.setInt(_streakKey, currentStreak + 1);
      } else if (difference > 1) {
        // Пропустил дни - streak сбрасывается
        await prefs.setInt(_streakKey, 1);
      }
      // Если difference == 0, то сегодня уже заходил - ничего не меняем
      
      await prefs.setString(_lastVisitKey, now.toIso8601String());
    }
  }
  
  /// Получить количество дней в приложении
  static Future<int> getDaysInApp() async {
    final prefs = await SharedPreferences.getInstance();
    final firstLaunchStr = prefs.getString(_firstLaunchKey);
    
    if (firstLaunchStr == null) {
      return 1;
    }
    
    final firstLaunch = DateTime.parse(firstLaunchStr);
    final now = DateTime.now();
    final difference = now.difference(firstLaunch).inDays + 1;
    
    return difference;
  }
  
  /// Получить текущий streak (дней подряд)
  static Future<int> getDaysStreak() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_streakKey) ?? 1;
  }
  
  /// Получить количество сыгранных игр
  static Future<int> getGamesPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_gamesPlayedKey) ?? 0;
  }
  
  /// Увеличить счетчик сыгранных игр
  static Future<void> incrementGamesPlayed() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_gamesPlayedKey) ?? 0;
    await prefs.setInt(_gamesPlayedKey, current + 1);
  }
  
  /// Получить общий счет
  static Future<int> getTotalScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_totalScoreKey) ?? 0;
  }
  
  /// Добавить очки к общему счету
  static Future<void> addScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_totalScoreKey) ?? 0;
    await prefs.setInt(_totalScoreKey, current + score);
  }
}

