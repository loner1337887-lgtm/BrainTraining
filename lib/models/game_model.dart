import 'daily_task_model.dart';

/// Модель мини-игры
class GameModel {
  final String id;
  final String title;
  final String description;
  final TaskType type;
  final String icon;
  final int experienceReward;
  final int? bestScore;
  final DateTime? lastPlayedAt;

  GameModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.icon,
    this.experienceReward = 10,
    this.bestScore,
    this.lastPlayedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString(),
      'icon': icon,
      'experienceReward': experienceReward,
      'bestScore': bestScore,
      'lastPlayedAt': lastPlayedAt?.toIso8601String(),
    };
  }

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: TaskType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => TaskType.memory,
      ),
      icon: json['icon'] as String,
      experienceReward: json['experienceReward'] as int? ?? 10,
      bestScore: json['bestScore'] as int?,
      lastPlayedAt: json['lastPlayedAt'] != null
          ? DateTime.parse(json['lastPlayedAt'] as String)
          : null,
    );
  }
}

