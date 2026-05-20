import 'package:flutter/material.dart';
import '../../core/constants.dart';

class MiniGameFrame extends StatelessWidget {
  final String instruction;
  final Widget child;

  const MiniGameFrame({super.key, required this.instruction, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(instruction, style: Theme.of(context).textTheme.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: 14),
        Expanded(child: child),
      ],
    );
  }
}

class Shake extends StatelessWidget {
  final bool shake;
  final Widget child;

  const Shake({super.key, required this.shake, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(shake),
      tween: Tween(begin: 0, end: shake ? 1 : 0),
      duration: const Duration(milliseconds: 320),
      builder: (_, value, child) {
        final dx = shake ? (value < 0.5 ? value : 1 - value) * 18 : 0.0;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: child,
    );
  }
}

BoxDecoration miniCardDecoration({Color color = AppColors.card, Color border = Colors.transparent}) {
  return BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: border, width: 3),
    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))],
  );
}
