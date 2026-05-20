import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import '../custom_button.dart';
import 'mini_game_helpers.dart';

class SortStepsGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const SortStepsGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<SortStepsGame> createState() => _SortStepsGameState();
}

class _SortStepsGameState extends State<SortStepsGame> {
  late List<String> _steps;
  late List<int> _order;
  int? _wrongIndex;
  bool _done = false;
  bool _ready = false;
  final Set<int> _awardedPositions = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ready) return;
    final data = widget.challenge.data(context.read<LanguageProvider>().language);
    _steps = List<String>.from(data['steps']);
    _order = List<int>.from(data['correct_order'])..shuffle();
    _ready = true;
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.challenge.data(context.watch<LanguageProvider>().language);
    return MiniGameFrame(
      instruction: data['instruction'],
      child: Column(
        children: [
          Expanded(
            child: ReorderableListView.builder(
              itemCount: _order.length,
              onReorder: _done ? (_, __) {} : _reorder,
              itemBuilder: (_, index) {
                final correctHere = List<int>.from(data['correct_order'])[index] == _order[index];
                final color = _done && correctHere ? AppColors.success.withValues(alpha: 0.14) : (_wrongIndex == index ? AppColors.error.withValues(alpha: 0.14) : AppColors.card);
                return Container(
                  key: ValueKey(_order[index]),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: miniCardDecoration(color: color, border: _wrongIndex == index ? AppColors.error : Colors.transparent),
                  child: Row(children: [CircleAvatar(child: Text('${index + 1}')), const SizedBox(width: 12), Expanded(child: Text(_steps[_order[index]], style: Theme.of(context).textTheme.bodyLarge)), const Icon(Icons.drag_handle_rounded)]),
                );
              },
            ),
          ),
          CustomButton(label: context.watch<LanguageProvider>().isArabic ? 'تحقق من الترتيب' : 'Vérifier l’ordre', icon: Icons.check_rounded, onPressed: _done ? null : () => _check(data)),
        ],
      ),
    );
  }

  void _reorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = _order.removeAt(oldIndex);
      _order.insert(newIndex, item);
      _wrongIndex = null;
    });
  }

  void _check(Map<String, dynamic> data) {
    final correct = List<int>.from(data['correct_order']);
    var points = 0;
    int? firstWrong;
    for (var i = 0; i < correct.length; i++) {
      if (_order[i] == correct[i]) {
        if (!_awardedPositions.contains(i)) {
          points += 2;
          _awardedPositions.add(i);
        }
      } else {
        firstWrong ??= i;
      }
    }
    context.read<GameProvider>().addScore(points > widget.challenge.points ? widget.challenge.points : points);
    if (firstWrong == null) {
      setState(() => _done = true);
      Future.delayed(const Duration(milliseconds: 850), widget.onChallengeComplete);
    } else {
      setState(() => _wrongIndex = firstWrong);
    }
  }
}
