import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../providers/language_provider.dart';
import 'login_screen.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.public_rounded,
              color: AppColors.secondary,
              size: 86,
            ),
            const SizedBox(height: 18),
            Text(
              language.text('chooseLanguage'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: _LanguageCard(
                    label: language.text('arabic'),
                    onTap: () => _select(context, 'ar'),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _LanguageCard(
                    label: language.text('french'),
                    onTap: () => _select(context, 'fr'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _select(BuildContext context, String code) async {
    await context.read<LanguageProvider>().setLanguage(code);
    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pushReplacement(slideFadeRoute(const LoginScreen()));
    }
  }
}

class _LanguageCard extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LanguageCard({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        height: 130,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}
