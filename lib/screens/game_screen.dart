import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../core/game_data.dart';
import '../core/game_types.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/mini_games/drag_and_drop_game.dart';
import '../widgets/mini_games/fill_in_the_blank_game.dart';
import '../widgets/mini_games/match_pairs_game.dart';
import '../widgets/mini_games/sort_steps_game.dart';
import '../widgets/mini_games/spot_the_mistake_game.dart';
import '../widgets/mini_games/tap_odd_one_out_game.dart';
import '../widgets/mini_games/true_or_false_timer_game.dart';
import 'results_screen.dart';

class GameScreen extends StatefulWidget {
  final int level;
  final bool resume;

  const GameScreen({super.key, required this.level, this.resume = true});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  bool _finished = false;
  late GameProvider _gameProvider;
  int? _userId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _userId = context.read<AuthProvider>().userId;
      final level = levelsData.firstWhere((item) => item.level == widget.level);
      _gameProvider.startLevel(widget.level, userId: _userId, resume: widget.resume, totalChallenges: level.challenges.length);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _gameProvider = context.read<GameProvider>();
    _userId = context.read<AuthProvider>().userId;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (!_finished) _saveResume();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive || state == AppLifecycleState.detached) {
      _saveResume();
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final game = context.watch<GameProvider>();
    final level = levelsData.firstWhere((item) => item.level == widget.level);
    final challenge = level.challenges[game.challengeIndex];
    return Scaffold(
      appBar: AppBar(title: Text(language.text(level.titleKey))),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)]),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (game.challengeIndex + 1) / level.challenges.length,
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('${language.text('score')}: ${game.score}'),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${language.text('level')} ${widget.level} - ${game.challengeIndex + 1}/${level.challenges.length}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    child: KeyedSubtree(
                      key: ValueKey('${widget.level}-${game.challengeIndex}'),
                      child: _buildChallenge(challenge),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChallenge(Challenge challenge) {
    switch (challenge.type) {
      case MiniGameType.dragAndDrop:
        return DragAndDropGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.spotTheMistake:
        return SpotTheMistakeGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.fillInTheBlank:
        return FillInTheBlankGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.trueOrFalseTimer:
        return TrueOrFalseTimerGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.tapOddOneOut:
        return TapOddOneOutGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.matchPairs:
        return MatchPairsGame(challenge: challenge, onChallengeComplete: _advance);
      case MiniGameType.sortSteps:
        return SortStepsGame(challenge: challenge, onChallengeComplete: _advance);
    }
  }

  void _advance() {
    if (!mounted) return;
    final level = levelsData.firstWhere((item) => item.level == widget.level);
    final hasNext = context.read<GameProvider>().moveNext(level.challenges.length);
    _saveResume();
    if (!hasNext) {
      _finished = true;
      Navigator.of(context, rootNavigator: true).pushReplacement(slideFadeRoute(ResultsScreen(level: widget.level)));
    }
  }

  void _saveResume() {
    if (!mounted) return;
    final userId = _userId;
    if (userId == null) return;
    final level = levelsData.firstWhere((item) => item.level == widget.level);
    _gameProvider.saveCurrentRun(userId, level.challenges.length);
  }
}
