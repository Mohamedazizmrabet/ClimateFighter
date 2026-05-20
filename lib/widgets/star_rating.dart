import 'package:flutter/material.dart';
import '../core/constants.dart';

class StarRating extends StatelessWidget {
  final int stars;
  final bool animated;

  const StarRating({super.key, required this.stars, this.animated = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        final icon = Icon(
          index < stars ? Icons.star_rounded : Icons.star_outline_rounded,
          color: AppColors.warning,
          size: 34,
        );
        if (!animated) return icon;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 350 + index * 180),
          curve: Curves.elasticOut,
          builder: (_, scale, child) =>
              Transform.scale(scale: scale, child: child),
          child: icon,
        );
      }),
    );
  }
}
