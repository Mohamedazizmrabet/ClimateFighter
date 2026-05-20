import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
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
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 24),
              const Icon(
                Icons.energy_savings_leaf_rounded,
                color: AppColors.primary,
                size: 86,
              ),
              Text(
                language.text('appName'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 30),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: language.text('email'),
                  prefixIcon: const Icon(Icons.email_rounded),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: language.text('password'),
                  prefixIcon: const Icon(Icons.lock_rounded),
                ),
              ),
              const SizedBox(height: 22),
              CustomButton(
                label: auth.loading ? '...' : language.text('login'),
                icon: Icons.login_rounded,
                onPressed: auth.loading ? null : () => _submit(context),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Navigator.of(context, rootNavigator: true).push(slideFadeRoute(const RegisterScreen())),
                child: Text(language.text('noAccount')),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    final language = context.read<LanguageProvider>();
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      _snack(context, language.text('required'));
      return;
    }
    final error = await context.read<AuthProvider>().login(
      _email.text.trim(),
      _password.text,
    );
    if (!context.mounted) return;
    if (error == null) {
      Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(slideFadeRoute(const HomeScreen()), (_) => false);
    } else {
      _snack(
        context,
        tr[language.language]!.containsKey(error)
            ? language.text(error)
            : language.text('loginFailed'),
      );
    }
  }

  void _snack(BuildContext context, String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));
}
