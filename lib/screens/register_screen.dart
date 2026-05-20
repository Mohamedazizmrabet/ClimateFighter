import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app.dart';
import '../core/constants.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(language.text('register'))),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFE3F2FD)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              language.text('createAccount'),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _username,
              decoration: InputDecoration(
                labelText: language.text('username'),
                prefixIcon: const Icon(Icons.person_rounded),
              ),
            ),
            const SizedBox(height: 14),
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
            const SizedBox(height: 14),
            TextField(
              controller: _confirm,
              obscureText: true,
              decoration: InputDecoration(
                labelText: language.text('confirmPassword'),
                prefixIcon: const Icon(Icons.verified_user_rounded),
              ),
            ),
            const SizedBox(height: 22),
            CustomButton(
              label: auth.loading ? '...' : language.text('createAccount'),
              icon: Icons.person_add_alt_1_rounded,
              onPressed: auth.loading ? null : () => _submit(context),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(language.text('haveAccount')),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context) async {
    final language = context.read<LanguageProvider>();
    final emailOk = RegExp(
      r'^[^@]+@[^@]+\.[^@]+$',
    ).hasMatch(_email.text.trim());
    String? error;
    if ([
      _username.text,
      _email.text,
      _password.text,
      _confirm.text,
    ].any((v) => v.trim().isEmpty))
      error = 'required';
    if (error == null && _username.text.trim().length < 3)
      error = 'shortUsername';
    if (error == null && !emailOk) error = 'invalidEmail';
    if (error == null && _password.text != _confirm.text)
      error = 'passwordMismatch';
    if (error != null) {
      _snack(context, language.text(error));
      return;
    }
    final result = await context.read<AuthProvider>().register(
      _username.text.trim(),
      _email.text.trim(),
      _password.text,
    );
    if (!context.mounted) return;
    if (result == null) {
      Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(slideFadeRoute(const HomeScreen()), (_) => false);
    } else {
      _snack(
        context,
        tr[language.language]!.containsKey(result)
            ? language.text(result)
            : language.text('registerFailed'),
      );
    }
  }

  void _snack(BuildContext context, String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));
}
