class LeaderboardModel {
  final int userId;
  final String username;
  final int totalScore;
  final int levelsCompleted;

  const LeaderboardModel({
    required this.userId,
    required this.username,
    required this.totalScore,
    required this.levelsCompleted,
  });

  factory LeaderboardModel.fromJson(Map<String, dynamic> json) =>
      LeaderboardModel(
        userId: int.parse(json['user_id'].toString()),
        username: json['username']?.toString() ?? '',
        totalScore: int.parse(json['total_score'].toString()),
        levelsCompleted: int.parse(json['levels_completed'].toString()),
      );
}
