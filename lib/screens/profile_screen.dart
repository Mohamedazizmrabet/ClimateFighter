import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../core/game_data.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';
import '../services/game_service.dart';
import '../widgets/star_rating.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _totalScore = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final userId = context.read<AuthProvider>().userId;
    if (userId == null) return;
    await context.read<GameProvider>().loadProgress(userId);
    try {
      final progress = await GameService().getUserProgress(userId);
      if (mounted) setState(() => _totalScore = progress.totalScore);
    } catch (error) {
      debugPrint('Profile progress summary failed: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    final game = context.watch<GameProvider>();
    final user = auth.user;
    return Scaffold(
      appBar: AppBar(title: Text(language.text('profile'))),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user?.username ?? '',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(user?.email ?? ''),
                  const SizedBox(height: 8),
                  Text('${language.text('joinDate')}: ${user?.createdAt.isNotEmpty == true ? user!.createdAt : '-'}'),
                  const SizedBox(height: 8),
                  Text(
                    '${language.text('totalScore')}: $_totalScore',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              language.text('progress'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            ...levelsData.map((level) {
              final best = game.bestScoreForLevel(level.level);
              final stars = game.starsForLevel(level.level);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        language.text(level.titleKey),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        StarRating(stars: stars),
                        Text(
                          best == 0
                              ? language.text('notPlayed')
                              : '${language.text('score')}: $best',
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
