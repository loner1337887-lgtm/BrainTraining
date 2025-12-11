/// Модель результата игры
class GameResultModel {
  final String gameId;
  final int score;
  final int maxScore;
  final int experienceGained;
  final DateTime completedAt;
  final Map<String, dynamic>? additionalData;

  GameResultModel({
    required this.gameId,
    required this.score,
    required this.maxScore,
    required this.experienceGained,
    required this.completedAt,
    this.additionalData,
  });

  double get percentage => (score / maxScore) * 100;

  Map<String, dynamic> toJson() {
    return {
      'gameId': gameId,
      'score': score,
      'maxScore': maxScore,
      'experienceGained': experienceGained,
      'completedAt': completedAt.toIso8601String(),
      'additionalData': additionalData,
    };
  }
}

