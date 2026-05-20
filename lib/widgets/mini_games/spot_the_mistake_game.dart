import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class SpotTheMistakeGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const SpotTheMistakeGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<SpotTheMistakeGame> createState() => _SpotTheMistakeGameState();
}

class _SpotTheMistakeGameState extends State<SpotTheMistakeGame> {
  int? _selected;
  int? _wrong;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final data = widget.challenge.data(language.language);
    final statements = List<String>.from(data['statements']);
    return MiniGameFrame(
      instruction: data['scene_description'],
      child: Column(
        children: [
          Expanded(flex: 2, child: Lottie.network(data['lottie_url'], fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.eco_rounded, size: 90, color: AppColors.primary))),
          Expanded(
            flex: 3,
            child: ListView.builder(
              itemCount: statements.length,
              itemBuilder: (_, index) {
                final correct = _done && index == data['mistake_index'];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Shake(
                    shake: _wrong == index,
                    child: InkWell(
                      onTap: _done ? null : () => _tap(index, data['mistake_index']),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: miniCardDecoration(color: correct ? AppColors.error.withValues(alpha: 0.12) : AppColors.card, border: correct ? AppColors.error : Colors.transparent),
                        child: Row(children: [Expanded(child: Text(statements[index], style: Theme.of(context).textTheme.bodyLarge)), if (correct) const Icon(Icons.close_rounded, color: AppColors.error)]),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_selected != null && !_done) Text(language.isArabic ? 'حاول مرة أخرى!' : 'Essaie encore !', style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w700)),
          if (_done) Text(data['explanation'], textAlign: TextAlign.center, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  void _tap(int index, int mistake) {
    if (index == mistake) {
      context.read<GameProvider>().addScore(widget.challenge.points);
      setState(() {
        _selected = index;
        _done = true;
      });
      Future.delayed(const Duration(milliseconds: 1000), widget.onChallengeComplete);
    } else {
      setState(() {
        _selected = index;
        _wrong = index;
      });
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _wrong = null);
      });
    }
  }
}
