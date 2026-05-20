import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/leaderboard_model.dart';

class LeaderboardTile extends StatelessWidget {
  final int rank;
  final LeaderboardModel item;
  final bool isCurrentUser;

  const LeaderboardTile({
    super.key,
    required this.rank,
    required this.item,
    required this.isCurrentUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isCurrentUser
            ? AppColors.primary.withValues(alpha: 0.16)
            : AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: rank <= 3 ? AppColors.accent : AppColors.secondary,
            foregroundColor: Colors.white,
            child: Text('$rank'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.username,
              style: Theme.of(context).textTheme.titleLarge,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item.totalScore}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text('${item.levelsCompleted}/4'),
            ],
          ),
        ],
      ),
    );
  }
}
