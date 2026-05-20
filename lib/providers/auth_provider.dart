import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();
  UserModel? _user;
  String _token = '';
  bool _loading = false;

  UserModel? get user => _user;
  int? get userId => _user?.id;
  String get token => _token;
  bool get isLoggedIn => _user != null;
  bool get loading => _loading;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt(AppConstants.userIdKey);
    final username = prefs.getString(AppConstants.usernameKey);
    final email = prefs.getString(AppConstants.emailKey);
    if (id != null && username != null && email != null) {
      _user = UserModel(
        id: id,
        username: username,
        email: email,
        createdAt: prefs.getString(AppConstants.createdAtKey) ?? '',
      );
      _token = prefs.getString(AppConstants.tokenKey) ?? '';
    }
    notifyListeners();
  }

  Future<String?> login(String email, String password) async {
    _loading = true;
    notifyListeners();
    try {
      final result = await _service.login(email, password);
      if (!result.success || result.user == null) return result.message;
      await _save(result.user!, result.token);
      return null;
    } catch (_) {
      return 'serverError';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<String?> register(
    String username,
    String email,
    String password,
  ) async {
    _loading = true;
    notifyListeners();
    try {
      final result = await _service.register(username, email, password);
      if (!result.success || result.user == null) return result.message;
      await _save(result.user!, result.token);
      return null;
    } catch (_) {
      return 'serverError';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _save(UserModel user, String token) async {
    _user = user;
    _token = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.userIdKey, user.id);
    await prefs.setString(AppConstants.usernameKey, user.username);
    await prefs.setString(AppConstants.emailKey, user.email);
    await prefs.setString(AppConstants.createdAtKey, user.createdAt);
    await prefs.setString(AppConstants.tokenKey, token);
  }

  Future<void> logout() async {
    _user = null;
    _token = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.userIdKey);
    await prefs.remove(AppConstants.usernameKey);
    await prefs.remove(AppConstants.emailKey);
    await prefs.remove(AppConstants.createdAtKey);
    await prefs.remove(AppConstants.tokenKey);
    notifyListeners();
  }
}
