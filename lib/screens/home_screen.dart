import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/language_provider.dart';
import '../services/game_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/language_toggle.dart';
import 'leaderboard_screen.dart';
import 'level_select_screen.dart';
import 'login_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      debugPrint('Home progress summary failed: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    final user = auth.user;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.accent,
                    child: Text(
                      (user?.username ?? '?')[0].toUpperCase(),
                      style: const TextStyle(fontSize: 28, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${language.text('welcome')}, ${user?.username ?? ''}!',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  IconButton(
                    onPressed: () => _languageDialog(context),
                    icon: const Icon(Icons.settings_rounded),
                    tooltip: language.text('settings'),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      color: AppColors.warning,
                      size: 42,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${language.text('totalScore')}: $_totalScore',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              CustomButton(
                label: language.text('play'),
                icon: Icons.play_arrow_rounded,
                onPressed: () => _open(context, const LevelSelectScreen()),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: language.text('leaderboard'),
                      icon: Icons.leaderboard_rounded,
                      color: AppColors.secondary,
                      onPressed: () => _open(context, const LeaderboardScreen()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      label: language.text('profile'),
                      icon: Icons.person_rounded,
                      color: AppColors.accent,
                      onPressed: () => _open(context, const ProfileScreen()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextButton.icon(
                onPressed: () async {
                  await context.read<AuthProvider>().logout();
                  if (context.mounted) {
                    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                      slideFadeRoute(const LoginScreen()),
                      (_) => false,
                    );
                  }
                },
                icon: const Icon(Icons.logout_rounded),
                label: Text(language.text('logout')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _languageDialog(BuildContext context) {
    final language = context.read<LanguageProvider>();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(language.text('changeLanguage')),
        content: const LanguageToggle(),
      ),
    );
  }

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context, rootNavigator: true).push(slideFadeRoute(screen));
  }
}
