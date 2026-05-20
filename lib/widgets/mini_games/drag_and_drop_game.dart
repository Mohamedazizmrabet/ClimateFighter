import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class DragAndDropGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const DragAndDropGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<DragAndDropGame> createState() => _DragAndDropGameState();
}

class _DragAndDropGameState extends State<DragAndDropGame> {
  final Set<int> _placed = {};
  int? _wrongIndex;
  int? _flashCategory;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    final data = widget.challenge.data(context.watch<LanguageProvider>().language);
    final items = List<Map<String, dynamic>>.from(data['items']);
    final categories = List<String>.from(data['categories']);
    return MiniGameFrame(
      instruction: data['instruction'],
      child: Column(
        children: [
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: List.generate(items.length, (index) {
                if (_placed.contains(index)) return const SizedBox.shrink();
                final card = Shake(
                  shake: _wrongIndex == index,
                  child: _ItemCard(label: items[index]['label']),
                );
                return Draggable<int>(
                  data: index,
                  feedback: Material(color: Colors.transparent, child: _ItemCard(label: items[index]['label'], floating: true)),
                  childWhenDragging: Opacity(opacity: 0.25, child: card),
                  child: card,
                );
              }),
            ),
          ),
          Row(
            children: List.generate(categories.length, (category) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: DragTarget<int>(
                    onAcceptWithDetails: (details) => _drop(details.data, category, items),
                    builder: (_, candidate, __) => AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 118,
                      padding: const EdgeInsets.all(10),
                      decoration: miniCardDecoration(
                        color: candidate.isNotEmpty ? AppColors.primary.withValues(alpha: 0.12) : AppColors.card,
                        border: _flashCategory == category ? AppColors.success : AppColors.secondary.withValues(alpha: 0.25),
                      ),
                      child: Center(child: Text(categories[category], textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge)),
                    ),
                  ),
                ),
              );
            }),
          ),
          AnimatedScale(scale: _done ? 1 : 0, duration: const Duration(milliseconds: 250), child: const Icon(Icons.volume_up_rounded, color: AppColors.success, size: 42)),
        ],
      ),
    );
  }

  void _drop(int index, int category, List<Map<String, dynamic>> items) {
    if (items[index]['correct_category'] == category) {
      context.read<GameProvider>().addScore(2);
      setState(() {
        _placed.add(index);
        _flashCategory = category;
      });
      Future.delayed(const Duration(milliseconds: 220), () {
        if (mounted) setState(() => _flashCategory = null);
      });
      if (_placed.length == items.length) _complete();
    } else {
      setState(() => _wrongIndex = index);
      Future.delayed(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _wrongIndex = null);
      });
    }
  }

  void _complete() {
    if (_done) return;
    setState(() => _done = true);
    Future.delayed(const Duration(milliseconds: 700), widget.onChallengeComplete);
  }
}

class _ItemCard extends StatelessWidget {
  final String label;
  final bool floating;

  const _ItemCard({required this.label, this.floating = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: miniCardDecoration(color: floating ? AppColors.accent : AppColors.card),
      child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: floating ? Colors.white : AppColors.textPrimary)),
    );
  }
}
