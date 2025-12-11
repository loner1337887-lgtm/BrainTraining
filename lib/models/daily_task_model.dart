/// Модель ежедневного задания
class DailyTaskModel {
  final String id;
  final String title;
  final String description;
  final TaskType type;
  final int experienceReward;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime createdAt;

  DailyTaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    this.experienceReward = 10,
    this.isCompleted = false,
    this.completedAt,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type.toString(),
      'experienceReward': experienceReward,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory DailyTaskModel.fromJson(Map<String, dynamic> json) {
    return DailyTaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: TaskType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => TaskType.memory,
      ),
      experienceReward: json['experienceReward'] as int? ?? 10,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  DailyTaskModel copyWith({
    String? id,
    String? title,
    String? description,
    TaskType? type,
    int? experienceReward,
    bool? isCompleted,
    DateTime? completedAt,
    DateTime? createdAt,
  }) {
    return DailyTaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      experienceReward: experienceReward ?? this.experienceReward,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// Типы заданий/мини-игр
enum TaskType {
  memory, // Память
  logic, // Логика
  attention, // Внимание
  creativity, // Креативность
}

