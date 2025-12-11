import 'package:shared_preferences/shared_preferences.dart';
import 'user_stats_service.dart';

/// Модель достижения
class Achievement {
  final String id;
  final String icon;
  final String titleKey;
  final String descriptionKey;
  final int targetValue;
  final AchievementType type;
  bool isUnlocked;
  int currentProgress;

  Achievement({
    required this.id,
    required this.icon,
    required this.titleKey,
    required this.descriptionKey,
    required this.targetValue,
    required this.type,
    this.isUnlocked = false,
    this.currentProgress = 0,
  });

  double get progressPercent => 
      targetValue > 0 ? (currentProgress / targetValue).clamp(0.0, 1.0) : 0.0;
}

enum AchievementType {
  gamesPlayed,
  daysStreak,
  daysInApp,
  totalScore,
  memoryGames,
  logicGames,
  attentionGames,
  creativityGames,
  level,
}

/// Сервис для управления достижениями
class AchievementsService {
  static const String _unlockedPrefix = 'achievement_unlocked_';
  static const String _progressPrefix = 'achievement_progress_';

  /// Получить все достижения с текущим прогрессом
  static Future<List<Achievement>> getAllAchievements() async {
    final prefs = await SharedPreferences.getInstance();
    
    final achievements = _getAchievementsList();
    
    // Загружаем прогресс для каждого достижения
    for (var achievement in achievements) {
      achievement.isUnlocked = prefs.getBool('$_unlockedPrefix${achievement.id}') ?? false;
      achievement.currentProgress = await _getProgressForType(achievement.type, prefs);
      
      // Проверяем, не разблокировано ли достижение
      if (!achievement.isUnlocked && achievement.currentProgress >= achievement.targetValue) {
        achievement.isUnlocked = true;
        await prefs.setBool('$_unlockedPrefix${achievement.id}', true);
      }
    }
    
    return achievements;
  }

  /// Получить прогресс для типа достижения
  static Future<int> _getProgressForType(AchievementType type, SharedPreferences prefs) async {
    switch (type) {
      case AchievementType.gamesPlayed:
        return await UserStatsService.getGamesPlayed();
      case AchievementType.daysStreak:
        return await UserStatsService.getDaysStreak();
      case AchievementType.daysInApp:
        return await UserStatsService.getDaysInApp();
      case AchievementType.totalScore:
        return await UserStatsService.getTotalScore();
      case AchievementType.memoryGames:
        return prefs.getInt('memory_games_completed') ?? 0;
      case AchievementType.logicGames:
        return prefs.getInt('logic_games_completed') ?? 0;
      case AchievementType.attentionGames:
        return prefs.getInt('attention_games_completed') ?? 0;
      case AchievementType.creativityGames:
        return prefs.getInt('creativity_games_completed') ?? 0;
      case AchievementType.level:
        return prefs.getInt('user_level') ?? 1;
    }
  }

  /// Увеличить прогресс для типа игры
  static Future<void> incrementGameTypeProgress(String gameType) async {
    final prefs = await SharedPreferences.getInstance();
    final key = '${gameType}_games_completed';
    final current = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, current + 1);
  }

  /// Получить количество разблокированных достижений
  static Future<int> getUnlockedCount() async {
    final achievements = await getAllAchievements();
    return achievements.where((a) => a.isUnlocked).length;
  }

  /// Список всех достижений
  static List<Achievement> _getAchievementsList() {
    return [
      // Первые шаги
      Achievement(
        id: 'first_game',
        icon: '🎮',
        titleKey: 'first_game',
        descriptionKey: 'first_game_desc',
        targetValue: 1,
        type: AchievementType.gamesPlayed,
      ),
      Achievement(
        id: 'first_win',
        icon: '🏆',
        titleKey: 'first_win',
        descriptionKey: 'first_win_desc',
        targetValue: 1,
        type: AchievementType.gamesPlayed,
      ),
      
      // Streak достижения
      Achievement(
        id: 'streak_3',
        icon: '🔥',
        titleKey: 'streak_3',
        descriptionKey: 'streak_3_desc',
        targetValue: 3,
        type: AchievementType.daysStreak,
      ),
      Achievement(
        id: 'streak_7',
        icon: '🔥',
        titleKey: 'streak_7',
        descriptionKey: 'streak_7_desc',
        targetValue: 7,
        type: AchievementType.daysStreak,
      ),
      Achievement(
        id: 'streak_30',
        icon: '💪',
        titleKey: 'streak_30',
        descriptionKey: 'streak_30_desc',
        targetValue: 30,
        type: AchievementType.daysStreak,
      ),
      
      // Дни в приложении
      Achievement(
        id: 'days_7',
        icon: '📅',
        titleKey: 'days_7',
        descriptionKey: 'days_7_desc',
        targetValue: 7,
        type: AchievementType.daysInApp,
      ),
      Achievement(
        id: 'days_30',
        icon: '📆',
        titleKey: 'days_30',
        descriptionKey: 'days_30_desc',
        targetValue: 30,
        type: AchievementType.daysInApp,
      ),
      Achievement(
        id: 'days_100',
        icon: '🎂',
        titleKey: 'days_100',
        descriptionKey: 'days_100_desc',
        targetValue: 100,
        type: AchievementType.daysInApp,
      ),
      
      // Игры по типам
      Achievement(
        id: 'memory_10',
        icon: '🧠',
        titleKey: 'memory_10',
        descriptionKey: 'memory_10_desc',
        targetValue: 10,
        type: AchievementType.memoryGames,
      ),
      Achievement(
        id: 'memory_50',
        icon: '🧠',
        titleKey: 'memory_master',
        descriptionKey: 'memory_master_desc',
        targetValue: 50,
        type: AchievementType.memoryGames,
      ),
      Achievement(
        id: 'logic_10',
        icon: '🧩',
        titleKey: 'logic_10',
        descriptionKey: 'logic_10_desc',
        targetValue: 10,
        type: AchievementType.logicGames,
      ),
      Achievement(
        id: 'logic_50',
        icon: '🧩',
        titleKey: 'logician',
        descriptionKey: 'logician_desc',
        targetValue: 50,
        type: AchievementType.logicGames,
      ),
      Achievement(
        id: 'attention_10',
        icon: '👁️',
        titleKey: 'attention_10',
        descriptionKey: 'attention_10_desc',
        targetValue: 10,
        type: AchievementType.attentionGames,
      ),
      Achievement(
        id: 'attention_50',
        icon: '👁️',
        titleKey: 'eagle_eye',
        descriptionKey: 'eagle_eye_desc',
        targetValue: 50,
        type: AchievementType.attentionGames,
      ),
      Achievement(
        id: 'creativity_10',
        icon: '🎨',
        titleKey: 'creativity_10',
        descriptionKey: 'creativity_10_desc',
        targetValue: 10,
        type: AchievementType.creativityGames,
      ),
      Achievement(
        id: 'creativity_30',
        icon: '🎨',
        titleKey: 'creative',
        descriptionKey: 'creative_desc',
        targetValue: 30,
        type: AchievementType.creativityGames,
      ),
      
      // Общее количество игр
      Achievement(
        id: 'games_10',
        icon: '🎯',
        titleKey: 'games_10',
        descriptionKey: 'games_10_desc',
        targetValue: 10,
        type: AchievementType.gamesPlayed,
      ),
      Achievement(
        id: 'games_50',
        icon: '🎯',
        titleKey: 'games_50',
        descriptionKey: 'games_50_desc',
        targetValue: 50,
        type: AchievementType.gamesPlayed,
      ),
      Achievement(
        id: 'games_100',
        icon: '🎯',
        titleKey: 'games_100',
        descriptionKey: 'games_100_desc',
        targetValue: 100,
        type: AchievementType.gamesPlayed,
      ),
      
      // Уровни
      Achievement(
        id: 'level_5',
        icon: '⭐',
        titleKey: 'level_5',
        descriptionKey: 'level_5_desc',
        targetValue: 5,
        type: AchievementType.level,
      ),
      Achievement(
        id: 'level_10',
        icon: '⭐',
        titleKey: 'level_10',
        descriptionKey: 'level_10_desc',
        targetValue: 10,
        type: AchievementType.level,
      ),
      Achievement(
        id: 'level_25',
        icon: '💎',
        titleKey: 'level_25',
        descriptionKey: 'level_25_desc',
        targetValue: 25,
        type: AchievementType.level,
      ),
      Achievement(
        id: 'level_50',
        icon: '👑',
        titleKey: 'level_50',
        descriptionKey: 'level_50_desc',
        targetValue: 50,
        type: AchievementType.level,
      ),
    ];
  }
}

