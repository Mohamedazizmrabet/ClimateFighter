class ScoreModel {
  final int level;
  final int score;
  final int stars;
  final String completedAt;

  const ScoreModel({
    required this.level,
    required this.score,
    required this.stars,
    this.completedAt = '',
  });

  factory ScoreModel.fromJson(Map<String, dynamic> json) => ScoreModel(
    level: int.parse(json['level'].toString()),
    score: int.parse(json['score'].toString()),
    stars: int.parse(json['stars'].toString()),
    completedAt: json['completed_at']?.toString() ?? '',
  );
}
