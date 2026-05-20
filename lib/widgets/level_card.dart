import 'package:flutter/material.dart';
import '../core/constants.dart';
import 'star_rating.dart';

class LevelCard extends StatelessWidget {
  final int level;
  final String title;
  final String goal;
  final int stars;
  final bool unlocked;
  final VoidCallback onTap;

  const LevelCard({
    super.key,
    required this.level,
    required this.title,
    required this.goal,
    required this.stars,
    required this.unlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = level.isOdd ? AppColors.primary : AppColors.secondary;
    return InkWell(
      onTap: unlocked ? onTap : null,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        decoration: BoxDecoration(
          color: unlocked
              ? AppColors.card
              : Colors.white.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.16),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    child: Text('$level'),
                  ),
                  const Spacer(),
                  Icon(
                    unlocked ? Icons.lock_open_rounded : Icons.lock_rounded,
                    color: unlocked ? color : AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(goal, maxLines: 2, overflow: TextOverflow.ellipsis),
              const Spacer(),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: stars / 3,
                  minHeight: 8,
                  color: color,
                  backgroundColor: color.withValues(alpha: 0.15),
                ),
              ),
              const SizedBox(height: 8),
              StarRating(stars: stars),
            ],
          ),
        ),
      ),
    );
  }
}
