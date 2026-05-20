import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class FillInTheBlankGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const FillInTheBlankGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<FillInTheBlankGame> createState() => _FillInTheBlankGameState();
}

class _FillInTheBlankGameState extends State<FillInTheBlankGame> {
  int? _chosen;
  int? _wrong;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.challenge.data(context.watch<LanguageProvider>().language);
    final options = List<String>.from(data['options']);
    return MiniGameFrame(
      instruction: '${data['sentence_before']} ______ ${data['sentence_after']}',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.all(20),
            decoration: miniCardDecoration(color: _done ? AppColors.success.withValues(alpha: 0.12) : AppColors.card),
            child: Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Text(data['sentence_before'], style: Theme.of(context).textTheme.headlineMedium),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(_done ? data['blank'] : '______', key: ValueKey(_done), style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primary, decoration: TextDecoration.underline)),
                ),
                Text(data['sentence_after'], style: Theme.of(context).textTheme.headlineMedium),
                if (_done) const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 34),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: List.generate(options.length, (index) {
              return Shake(
                shake: _wrong == index,
                child: ChoiceChip(
                  label: Text(options[index]),
                  selected: _chosen == index,
                  onSelected: _done ? null : (_) => _tap(index, data['correct_index']),
                  selectedColor: _done && index == data['correct_index'] ? AppColors.success : AppColors.error,
                  labelStyle: TextStyle(color: _chosen == index ? Colors.white : AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  void _tap(int index, int correct) {
    setState(() => _chosen = index);
    if (index == correct) {
      context.read<GameProvider>().addScore(widget.challenge.points);
      setState(() => _done = true);
      Future.delayed(const Duration(milliseconds: 900), widget.onChallengeComplete);
    } else {
      setState(() => _wrong = index);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _wrong = null);
      });
    }
  }
}
