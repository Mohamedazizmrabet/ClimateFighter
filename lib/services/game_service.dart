import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/score_model.dart';
import '../models/user_model.dart';

class UserProgress {
  final UserModel user;
  final int totalScore;
  final int levelsCompleted;
  final List<ScoreModel> scores;

  const UserProgress({
    required this.user,
    required this.totalScore,
    required this.levelsCompleted,
    required this.scores,
  });
}

class SavedLevelProgress {
  final int level;
  final int challengeIndex;
  final int score;

  const SavedLevelProgress({required this.level, required this.challengeIndex, required this.score});

  factory SavedLevelProgress.fromJson(Map<String, dynamic> json) => SavedLevelProgress(
        level: int.parse(json['level'].toString()),
        challengeIndex: int.parse(json['challenge_index'].toString()),
        score: int.parse(json['score'].toString()),
      );
}

class GameService {
  Future<bool> saveScore({
    required int userId,
    required int level,
    required int score,
    required int stars,
  }) async {
    final response = await http
        .post(
          Uri.parse('${AppConstants.apiBaseUrl}/save_score.php'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'user_id': userId,
            'level': level,
            'score': score,
            'stars': stars,
          }),
        )
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['success'] == true;
  }

  Future<UserProgress> getUserProgress(int userId) async {
    final response = await http
        .get(
          Uri.parse(
            '${AppConstants.apiBaseUrl}/get_user_progress.php?user_id=$userId',
          ),
        )
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    if (data['success'] != true) {
      throw Exception(data['message'] ?? 'Progress unavailable');
    }
    final summary = data['summary'] as Map<String, dynamic>? ?? {};
    final scores = (data['progress'] as List<dynamic>? ?? [])
        .map((item) => ScoreModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return UserProgress(
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
      totalScore: int.parse((summary['total_score'] ?? 0).toString()),
      levelsCompleted: int.parse((summary['levels_completed'] ?? 0).toString()),
      scores: scores,
    );
  }

  Future<bool> saveLevelProgress({required int userId, required int level, required int challengeIndex, required int score}) async {
    final response = await http
        .post(
          Uri.parse('${AppConstants.apiBaseUrl}/save_progress.php'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'user_id': userId, 'level': level, 'challenge_index': challengeIndex, 'score': score}),
        )
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body.trim()) as Map<String, dynamic>;
    return data['success'] == true;
  }

  Future<SavedLevelProgress?> getLevelProgress({required int userId, required int level}) async {
    final response = await http
        .get(Uri.parse('${AppConstants.apiBaseUrl}/get_progress.php?user_id=$userId&level=$level'))
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body.trim()) as Map<String, dynamic>;
    if (data['success'] != true || data['progress'] == null) return null;
    return SavedLevelProgress.fromJson(data['progress'] as Map<String, dynamic>);
  }

  Future<bool> clearLevelProgress({required int userId, required int level}) async {
    final response = await http
        .post(
          Uri.parse('${AppConstants.apiBaseUrl}/clear_progress.php'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'user_id': userId, 'level': level}),
        )
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body.trim()) as Map<String, dynamic>;
    return data['success'] == true;
  }
}
