import 'package:flutter/material.dart';
import '../models/score_model.dart';
import '../services/game_service.dart';

class GameProvider extends ChangeNotifier {
  final GameService _service = GameService();
  int _challengeIndex = 0;
  int _score = 0;
  int _challengeStartScore = 0;
  int _lastLevel = 1;
  List<ScoreModel> _progress = [];
  bool _saving = false;

  int get challengeIndex => _challengeIndex;
  int get score => _score;
  int get lastLevel => _lastLevel;
  List<ScoreModel> get progress => _progress;
  bool get saving => _saving;

  Future<void> startLevel(int level, {int? userId, bool resume = true, int? totalChallenges}) async {
    _lastLevel = level;
    _challengeIndex = 0;
    _score = 0;
    _challengeStartScore = 0;
    if (resume && userId != null) {
      try {
        final saved = await _service.getLevelProgress(userId: userId, level: level);
        if (saved != null) {
          _challengeIndex = saved.challengeIndex;
          _score = saved.score;
          _challengeStartScore = _score;
          if (totalChallenges != null) {
            _challengeIndex = _challengeIndex.clamp(0, totalChallenges - 1).toInt();
          }
        }
      } catch (error) {
        debugPrint('Resume load failed: $error');
      }
    }
    notifyListeners();
  }

  void addScore(int points) {
    _score += points;
    notifyListeners();
  }

  bool moveNext(int total) {
    if (_challengeIndex < total - 1) {
      _challengeIndex++;
      _challengeStartScore = _score;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> saveCurrentRun(int userId, int totalChallenges) async {
    final safeIndex = _challengeIndex.clamp(0, totalChallenges - 1).toInt();
    try {
      await _service.saveLevelProgress(userId: userId, level: _lastLevel, challengeIndex: safeIndex, score: _challengeStartScore);
    } catch (error) {
      debugPrint('Progress save failed: $error');
    }
  }

  Future<void> clearSavedRun(int userId, int level) async {
    try {
      await _service.clearLevelProgress(userId: userId, level: level);
    } catch (error) {
      debugPrint('Progress clear failed: $error');
    }
  }

  Future<bool> hasSavedRun(int userId, int level) async {
    try {
      return await _service.getLevelProgress(userId: userId, level: level) != null;
    } catch (error) {
      debugPrint('Progress check failed: $error');
      return false;
    }
  }

  int starsForScore(int score) {
    if (score >= 80) return 3;
    if (score >= 60) return 2;
    if (score >= 40) return 1;
    return 0;
  }

  int starsForLevel(int level) {
    final matches = _progress.where((score) => score.level == level);
    if (matches.isEmpty) return 0;
    return matches.map((score) => score.stars).reduce((a, b) => a > b ? a : b);
  }

  int bestScoreForLevel(int level) {
    final matches = _progress.where((score) => score.level == level);
    if (matches.isEmpty) return 0;
    return matches.map((score) => score.score).reduce((a, b) => a > b ? a : b);
  }

  bool isUnlocked(int level) => level == 1 || starsForLevel(level - 1) > 0;

  Future<void> loadProgress(int userId) async {
    try {
      final progress = await _service.getUserProgress(userId);
      _progress = progress.scores;
      notifyListeners();
    } catch (error) {
      debugPrint('Progress load failed: $error');
    }
  }

  Future<bool> saveScore(int userId, int level, int score) async {
    final stars = starsForScore(score);
    _saving = true;
    notifyListeners();
    try {
      var ok = await _service.saveScore(
        userId: userId,
        level: level,
        score: score,
        stars: stars,
      );
      if (!ok) {
        ok = await _service.saveScore(
          userId: userId,
          level: level,
          score: score,
          stars: stars,
        );
      }
      if (ok) {
        _progress.removeWhere(
          (item) => item.level == level && item.score <= score,
        );
        _progress.add(ScoreModel(level: level, score: score, stars: stars));
      }
      return ok;
    } catch (_) {
      try {
        return await _service.saveScore(
          userId: userId,
          level: level,
          score: score,
          stars: stars,
        );
      } catch (_) {
        return false;
      }
    } finally {
      _saving = false;
      notifyListeners();
    }
  }
}
