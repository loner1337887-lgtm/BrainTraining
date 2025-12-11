/// Модель пользователя
class UserModel {
  final String id;
  final String username;
  final String email;
  final String? avatarUrl;
  final int level;
  final int experience;
  final int experienceToNextLevel;
  final SkillsModel skills;
  final DateTime createdAt;
  final DateTime? lastActiveAt;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.avatarUrl,
    this.level = 1,
    this.experience = 0,
    this.experienceToNextLevel = 100,
    required this.skills,
    required this.createdAt,
    this.lastActiveAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'avatarUrl': avatarUrl,
      'level': level,
      'experience': experience,
      'experienceToNextLevel': experienceToNextLevel,
      'skills': skills.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'lastActiveAt': lastActiveAt?.toIso8601String(),
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      level: json['level'] as int? ?? 1,
      experience: json['experience'] as int? ?? 0,
      experienceToNextLevel: json['experienceToNextLevel'] as int? ?? 100,
      skills: SkillsModel.fromJson(json['skills'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActiveAt: json['lastActiveAt'] != null
          ? DateTime.parse(json['lastActiveAt'] as String)
          : null,
    );
  }

  UserModel copyWith({
    String? id,
    String? username,
    String? email,
    String? avatarUrl,
    int? level,
    int? experience,
    int? experienceToNextLevel,
    SkillsModel? skills,
    DateTime? createdAt,
    DateTime? lastActiveAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      level: level ?? this.level,
      experience: experience ?? this.experience,
      experienceToNextLevel: experienceToNextLevel ?? this.experienceToNextLevel,
      skills: skills ?? this.skills,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }
}

/// Модель навыков пользователя
class SkillsModel {
  final int logic; // Логика (0-100)
  final int memory; // Память (0-100)
  final int attention; // Внимание (0-100)
  final int creativity; // Креативность (0-100)

  SkillsModel({
    this.logic = 0,
    this.memory = 0,
    this.attention = 0,
    this.creativity = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'logic': logic,
      'memory': memory,
      'attention': attention,
      'creativity': creativity,
    };
  }

  factory SkillsModel.fromJson(Map<String, dynamic> json) {
    return SkillsModel(
      logic: json['logic'] as int? ?? 0,
      memory: json['memory'] as int? ?? 0,
      attention: json['attention'] as int? ?? 0,
      creativity: json['creativity'] as int? ?? 0,
    );
  }

  SkillsModel copyWith({
    int? logic,
    int? memory,
    int? attention,
    int? creativity,
  }) {
    return SkillsModel(
      logic: logic ?? this.logic,
      memory: memory ?? this.memory,
      attention: attention ?? this.attention,
      creativity: creativity ?? this.creativity,
    );
  }
}

