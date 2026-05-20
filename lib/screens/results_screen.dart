import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../core/game_data.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/star_rating.dart';
import 'game_screen.dart';
import 'level_select_screen.dart';

class ResultsScreen extends StatefulWidget {
  final int level;

  const ResultsScreen({super.key, required this.level});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late final ConfettiController _confetti = ConfettiController(
    duration: const Duration(seconds: 2),
  );
  bool _saved = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _save());
  }

  Future<void> _save() async {
    final auth = context.read<AuthProvider>();
    final game = context.read<GameProvider>();
    final stars = game.starsForScore(game.score);
    if (stars == 3) _confetti.play();
    final userId = auth.userId;
    if (userId == null) return;
    final ok = await game.saveScore(userId, widget.level, game.score);
    if (ok) {
      await game.clearSavedRun(userId, widget.level);
    }
    if (mounted) setState(() => _saved = ok);
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final game = context.watch<GameProvider>();
    final stars = game.starsForScore(game.score);
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
              ),
            ),
            child: SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const SizedBox(height: 48),
                  const Icon(
                    Icons.emoji_events_rounded,
                    color: AppColors.warning,
                    size: 92,
                  ),
                  Text(
                    language.text('results'),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    '${language.text('score')}: ${game.score}',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 14),
                  Center(child: StarRating(stars: stars, animated: true)),
                  const SizedBox(height: 12),
                  if (!_saved)
                    Text(
                      language.text('scoreSavedWarning'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.warning),
                    ),
                  const SizedBox(height: 26),
                  CustomButton(
                    label: language.text('playAgain'),
                    icon: Icons.replay_rounded,
                    onPressed: () => Navigator.of(context, rootNavigator: true).pushReplacement(
                      slideFadeRoute(GameScreen(level: widget.level, resume: false)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (widget.level < levelsData.length)
                    CustomButton(
                      label: language.text('nextLevel'),
                      icon: Icons.arrow_forward_rounded,
                      color: AppColors.secondary,
                      onPressed: stars > 0
                          ? () => Navigator.of(context, rootNavigator: true).pushReplacement(
                              slideFadeRoute(
                                GameScreen(level: widget.level + 1),
                              ),
                            )
                          : null,
                    ),
                  const SizedBox(height: 12),
                  CustomButton(
                    label: language.text('backToLevels'),
                    icon: Icons.grid_view_rounded,
                    color: AppColors.accent,
                    onPressed: () => Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                      slideFadeRoute(const LevelSelectScreen()),
                      (route) => route.isFirst,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ConfettiWidget(
            confettiController: _confetti,
            blastDirectionality: BlastDirectionality.explosive,
            emissionFrequency: 0.08,
            numberOfParticles: 24,
            gravity: 0.18,
          ),
        ],
      ),
    );
  }
}
