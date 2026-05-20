import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../core/game_data.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/level_card.dart';
import 'game_screen.dart';

class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final game = context.watch<GameProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(language.text('levels'))),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: GridView.builder(
          padding: const EdgeInsets.all(18),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.72,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemCount: levelsData.length,
          itemBuilder: (context, index) {
            final level = levelsData[index];
            return LevelCard(
              level: level.level,
              title: language.text(level.titleKey),
              goal: language.text(level.goalKey),
              stars: game.starsForLevel(level.level),
              unlocked: game.isUnlocked(level.level),
              onTap: () => _openLevel(context, level.level),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openLevel(BuildContext context, int level) async {
    final userId = context.read<AuthProvider>().userId;
    final game = context.read<GameProvider>();
    final language = context.read<LanguageProvider>();
    var resume = true;
    if (userId != null && await game.hasSavedRun(userId, level) && context.mounted) {
      final choice = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(language.text('resumeLevel')),
          content: Text(language.text('resumeMessage')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(language.text('restartLevel'))),
            ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text(language.text('continue'))),
          ],
        ),
      );
      resume = choice ?? true;
      if (!resume && userId != null) {
        await game.clearSavedRun(userId, level);
      }
    }
    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).push(slideFadeRoute(GameScreen(level: level, resume: resume)));
    }
  }
}
