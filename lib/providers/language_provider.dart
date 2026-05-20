import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class LanguageProvider extends ChangeNotifier {
  String _language = 'ar';
  bool _loaded = false;

  String get language => _language;
  bool get isArabic => _language == 'ar';
  bool get loaded => _loaded;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _language = prefs.getString(AppConstants.languageKey) ?? 'ar';
    _loaded = true;
    notifyListeners();
  }

  Future<void> setLanguage(String language) async {
    _language = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.languageKey, language);
    notifyListeners();
  }

  String text(String key) => t(_language, key);
}
