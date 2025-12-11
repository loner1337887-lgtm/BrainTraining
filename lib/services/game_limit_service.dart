import 'package:shared_preferences/shared_preferences.dart';

/// Сервис для управления лимитами игр (1 раз в день)
class GameLimitService {
  static const String _keyPrefix = 'game_played_';

  /// Проверяет, можно ли играть в игру сегодня
  static Future<bool> canPlayGame(String gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayedKey = '$_keyPrefix$gameId';
    final lastPlayedDate = prefs.getString(lastPlayedKey);

    if (lastPlayedDate == null) {
      return true;
    }

    final lastPlayed = DateTime.parse(lastPlayedDate);
    final today = DateTime.now();

    // Проверяем, была ли игра сыграна сегодня
    return !_isSameDay(lastPlayed, today);
  }

  /// Отмечает игру как сыгранную сегодня
  static Future<void> markGameAsPlayed(String gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayedKey = '$_keyPrefix$gameId';
    await prefs.setString(lastPlayedKey, DateTime.now().toIso8601String());
  }

  /// Получает время до следующей возможности играть
  static Future<Duration> getTimeUntilNextPlay(String gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayedKey = '$_keyPrefix$gameId';
    final lastPlayedDate = prefs.getString(lastPlayedKey);

    if (lastPlayedDate == null) {
      return Duration.zero;
    }

    final lastPlayed = DateTime.parse(lastPlayedDate);
    final tomorrow = DateTime(
      lastPlayed.year,
      lastPlayed.month,
      lastPlayed.day + 1,
    );
    final now = DateTime.now();

    if (now.isAfter(tomorrow)) {
      return Duration.zero;
    }

    return tomorrow.difference(now);
  }

  /// Получает статус всех игр
  static Future<Map<String, bool>> getAllGamesStatus(List<String> gameIds) async {
    final Map<String, bool> status = {};
    for (final gameId in gameIds) {
      status[gameId] = await canPlayGame(gameId);
    }
    return status;
  }

  /// Сбрасывает лимит для конкретной игры (для тестирования)
  static Future<void> resetGameLimit(String gameId) async {
    final prefs = await SharedPreferences.getInstance();
    final lastPlayedKey = '$_keyPrefix$gameId';
    await prefs.remove(lastPlayedKey);
  }

  /// Сбрасывает все лимиты (для тестирования)
  static Future<void> resetAllLimits() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((key) => key.startsWith(_keyPrefix));
    for (final key in keys) {
      await prefs.remove(key);
    }
  }

  static bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}

