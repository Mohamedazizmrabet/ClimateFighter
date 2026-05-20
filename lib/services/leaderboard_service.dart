import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/leaderboard_model.dart';

class LeaderboardService {
  Future<List<LeaderboardModel>> fetchTopPlayers() async {
    final response = await http
        .get(Uri.parse('${AppConstants.apiBaseUrl}/get_leaderboard.php'))
        .timeout(const Duration(seconds: 10));
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    if (data['success'] != true) {
      throw Exception(data['message'] ?? 'Leaderboard unavailable');
    }
    return (data['leaderboard'] as List<dynamic>? ?? [])
        .map((item) => LeaderboardModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
