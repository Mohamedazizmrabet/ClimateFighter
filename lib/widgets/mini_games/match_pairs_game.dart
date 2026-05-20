import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class MatchPairsGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const MatchPairsGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<MatchPairsGame> createState() => _MatchPairsGameState();
}

class _MatchPairsGameState extends State<MatchPairsGame> {
  late List<Map<String, dynamic>> _pairs;
  late List<int> _rightOrder;
  int? _left;
  int? _right;
  final Set<int> _matched = {};
  bool _wrongFlash = false;
  bool _ready = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_ready) return;
    _pairs = List<Map<String, dynamic>>.from(widget.challenge.data(context.read<LanguageProvider>().language)['pairs']);
    _rightOrder = List.generate(_pairs.length, (index) => index)..shuffle();
    _ready = true;
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    return MiniGameFrame(
      instruction: language.isArabic ? 'طابق كل كلمة مع معناها:' : 'Associe chaque mot à sa définition :',
      child: Row(
        children: [
          Expanded(child: _column(isLeft: true)),
          const SizedBox(width: 10),
          Expanded(child: _column(isLeft: false)),
        ],
      ),
    );
  }

  Widget _column({required bool isLeft}) {
    return ListView.builder(
      itemCount: _pairs.length,
      itemBuilder: (_, row) {
        final pairIndex = isLeft ? row : _rightOrder[row];
        final selected = isLeft ? _left == pairIndex : _right == pairIndex;
        final matched = _matched.contains(pairIndex);
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: InkWell(
            onTap: matched ? null : () => _select(isLeft, pairIndex),
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(minHeight: 72),
              decoration: miniCardDecoration(
                color: matched ? AppColors.success.withValues(alpha: 0.16) : (_wrongFlash && selected ? AppColors.error.withValues(alpha: 0.16) : AppColors.card),
                border: selected ? (_wrongFlash ? AppColors.error : AppColors.secondary) : Colors.transparent,
              ),
              child: Center(child: Text(isLeft ? _pairs[pairIndex]['term'] : _pairs[pairIndex]['definition'], textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))),
            ),
          ),
        );
      },
    );
  }

  void _select(bool leftSide, int index) {
    setState(() {
      if (leftSide) {
        _left = index;
      } else {
        _right = index;
      }
    });
    if (_left == null || _right == null) return;
    if (_left == _right) {
      context.read<GameProvider>().addScore(2);
      setState(() {
        _matched.add(index);
        _left = null;
        _right = null;
      });
      if (_matched.length == _pairs.length) {
        Future.delayed(const Duration(milliseconds: 650), widget.onChallengeComplete);
      }
    } else {
      setState(() => _wrongFlash = true);
      Future.delayed(const Duration(milliseconds: 380), () {
        if (!mounted) return;
        setState(() {
          _left = null;
          _right = null;
          _wrongFlash = false;
        });
      });
    }
  }
}
