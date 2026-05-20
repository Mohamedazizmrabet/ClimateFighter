import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/leaderboard_model.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../services/leaderboard_service.dart';
import '../widgets/leaderboard_tile.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  late Future<List<LeaderboardModel>> _future = LeaderboardService()
      .fetchTopPlayers();

  Future<void> _refresh() async {
    setState(() => _future = LeaderboardService().fetchTopPlayers());
    await _future;
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final userId = context.watch<AuthProvider>().userId;
    return Scaffold(
      appBar: AppBar(title: Text(language.text('leaderboard'))),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: FutureBuilder<List<LeaderboardModel>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting)
              return const Center(child: CircularProgressIndicator());
            if (snapshot.hasError)
              return _ErrorView(
                message: language.text('offlineBody'),
                retry: _refresh,
                retryLabel: language.text('retry'),
              );
            final items = snapshot.data ?? [];
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView.builder(
                padding: const EdgeInsets.all(18),
                itemCount: items.length,
                itemBuilder: (context, index) => LeaderboardTile(
                  rank: index + 1,
                  item: items[index],
                  isCurrentUser: items[index].userId == userId,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final String retryLabel;
  final Future<void> Function() retry;

  const _ErrorView({
    required this.message,
    required this.retryLabel,
    required this.retry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 76,
              color: AppColors.error,
            ),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: retry, child: Text(retryLabel)),
          ],
        ),
      ),
    );
  }
}
