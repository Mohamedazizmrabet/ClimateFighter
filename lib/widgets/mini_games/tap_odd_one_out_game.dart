import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class TapOddOneOutGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const TapOddOneOutGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<TapOddOneOutGame> createState() => _TapOddOneOutGameState();
}

class _TapOddOneOutGameState extends State<TapOddOneOutGame> {
  int? _wrong;
  int? _selected;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.challenge.data(context.watch<LanguageProvider>().language);
    final items = List<Map<String, dynamic>>.from(data['items']);
    return MiniGameFrame(
      instruction: data['instruction'],
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.25),
              itemCount: items.length,
              itemBuilder: (_, index) {
                final correct = _done && index == data['odd_index'];
                return Shake(
                  shake: _wrong == index,
                  child: AnimatedRotation(
                    turns: correct ? 1 : 0,
                    duration: const Duration(milliseconds: 500),
                    child: InkWell(
                      onTap: _done ? null : () => _tap(index, data['odd_index']),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: miniCardDecoration(color: correct ? AppColors.success.withValues(alpha: 0.16) : AppColors.card, border: _selected == index ? AppColors.primary : Colors.transparent),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(items[index]['icon'] as IconData, size: 42, color: correct ? AppColors.success : AppColors.secondary), const SizedBox(height: 8), Text(items[index]['label'], textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge)]),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_done) Text(data['explanation'], textAlign: TextAlign.center, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  void _tap(int index, int odd) {
    setState(() => _selected = index);
    if (index == odd) {
      context.read<GameProvider>().addScore(widget.challenge.points);
      setState(() => _done = true);
      Future.delayed(const Duration(milliseconds: 1000), widget.onChallengeComplete);
    } else {
      setState(() => _wrong = index);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _wrong = null);
      });
    }
  }
}
