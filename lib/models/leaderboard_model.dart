import 'user_model.dart';

/// Модель рейтинга пользователя
class LeaderboardModel {
  final String userId;
  final String username;
  final String? avatarUrl;
  final int level;
  final int totalExperience;
  final int rank;
  final SkillsModel skills;

  LeaderboardModel({
    required this.userId,
    required this.username,
    this.avatarUrl,
    required this.level,
    required this.totalExperience,
    required this.rank,
    required this.skills,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'username': username,
      'avatarUrl': avatarUrl,
      'level': level,
      'totalExperience': totalExperience,
      'rank': rank,
      'skills': skills.toJson(),
    };
  }

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardModel(
      userId: json['userId'] as String,
      username: json['username'] as String,
      avatarUrl: json['avatarUrl'] as String?,
      level: json['level'] as int,
      totalExperience: json['totalExperience'] as int,
      rank: json['rank'] as int,
      skills: SkillsModel.fromJson(json['skills'] as Map<String, dynamic>),
    );
  }
}

