import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants.dart';
import '../../core/game_types.dart';
import '../../providers/game_provider.dart';
import '../../providers/language_provider.dart';
import 'mini_game_helpers.dart';

class TrueOrFalseTimerGame extends StatefulWidget {
  final Challenge challenge;
  final VoidCallback onChallengeComplete;

  const TrueOrFalseTimerGame({super.key, required this.challenge, required this.onChallengeComplete});

  @override
  State<TrueOrFalseTimerGame> createState() => _TrueOrFalseTimerGameState();
}

class _TrueOrFalseTimerGameState extends State<TrueOrFalseTimerGame> {
  Timer? _timer;
  double _remaining = 10;
  bool? _correct;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      if (!mounted || _answered) return;
      final next = _remaining - 0.1;
      setState(() => _remaining = next < 0 ? 0 : next);
      if (_remaining <= 0) _answer(null);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final data = widget.challenge.data(language.language);
    return MiniGameFrame(
      instruction: language.isArabic ? 'صحيح أم خطأ؟' : 'Vrai ou faux ?',
      child: Column(
        children: [
          LinearProgressIndicator(value: _remaining / 10, minHeight: 12, color: _remaining > 4 ? AppColors.primary : AppColors.warning, borderRadius: BorderRadius.circular(10)),
          const SizedBox(height: 18),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: miniCardDecoration(color: _correct == null ? AppColors.card : (_correct! ? AppColors.success.withValues(alpha: 0.12) : AppColors.error.withValues(alpha: 0.12))),
              child: Center(child: Text(data['statement'], textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium)),
            ),
          ),
          const SizedBox(height: 18),
          if (!_answered)
            Row(
              children: [
                Expanded(child: ElevatedButton.icon(onPressed: () => _answer(true), icon: const Icon(Icons.check_rounded), label: Text(language.isArabic ? 'صحيح' : 'Vrai'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.success, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(58)))),
                const SizedBox(width: 12),
                Expanded(child: ElevatedButton.icon(onPressed: () => _answer(false), icon: const Icon(Icons.close_rounded), label: Text(language.isArabic ? 'خطأ' : 'Faux'), style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(58)))),
              ],
            )
          else
            Text(data['explanation'], textAlign: TextAlign.center, style: TextStyle(color: _correct == true ? AppColors.success : AppColors.error, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  void _answer(bool? answer) {
    if (_answered) return;
    final data = widget.challenge.data(context.read<LanguageProvider>().language);
    final ok = answer == data['is_true'];
    _timer?.cancel();
    if (ok) {
      final bonus = _remaining >= 5 ? 5 : 0;
      context.read<GameProvider>().addScore(widget.challenge.points + bonus);
    }
    setState(() {
      _answered = true;
      _correct = ok;
    });
    Future.delayed(const Duration(milliseconds: 1300), widget.onChallengeComplete);
  }
}
