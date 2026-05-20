import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'providers/auth_provider.dart';
import 'providers/game_provider.dart';
import 'providers/language_provider.dart';
import 'screens/splash_screen.dart';

class ClimateFighterApp extends StatelessWidget {
  const ClimateFighterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()..load()),
        ChangeNotifierProvider(create: (_) => AuthProvider()..loadSession()),
        ChangeNotifierProvider(create: (_) => GameProvider()),
      ],
      child: Consumer<LanguageProvider>(
        builder: (context, language, _) {
          return Directionality(
            textDirection: language.isArabic
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: MaterialApp(
              title: language.text('appName'),
              debugShowCheckedModeBanner: false,
              theme: buildAppTheme(),
              home: const SplashScreen(),
            ),
          );
        },
      ),
    );
  }
}

Route<T> slideFadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (_, animation, __) => page,
    transitionsBuilder: (_, animation, __, child) {
      final tween = Tween(
        begin: const Offset(0.08, 0.02),
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeOutCubic));
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(position: animation.drive(tween), child: child),
      );
    },
  );
}
