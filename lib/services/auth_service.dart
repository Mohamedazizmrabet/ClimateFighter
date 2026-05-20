import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/constants.dart';
import '../models/user_model.dart';

class AuthResponse {
  final bool success;
  final String message;
  final String token;
  final UserModel? user;

  const AuthResponse({
    required this.success,
    required this.message,
    this.token = '',
    this.user,
  });
}

class AuthService {
  Map<String, dynamic> _decode(String body) {
    final cleanBody = body.trim().replaceFirst(RegExp(r'^\uFEFF+'), '');
    return jsonDecode(cleanBody) as Map<String, dynamic>;
  }

  Future<AuthResponse> login(String email, String password) async {
    final response = await http
        .post(
          Uri.parse('${AppConstants.apiBaseUrl}/login.php'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'email': email, 'password': password}),
        )
        .timeout(const Duration(seconds: 10));
    final data = _decode(response.body);
    return AuthResponse(
      success: data['success'] == true,
      message: data['message']?.toString() ?? '',
      token: data['token']?.toString() ?? '',
      user: data['user'] == null ? null : UserModel.fromJson(data['user']),
    );
  }

  Future<AuthResponse> register(
    String username,
    String email,
    String password,
  ) async {
    final response = await http
        .post(
          Uri.parse('${AppConstants.apiBaseUrl}/register.php'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'username': username,
            'email': email,
            'password': password,
          }),
        )
        .timeout(const Duration(seconds: 10));
    final data = _decode(response.body);
    if (data['success'] == true) {
      return login(email, password);
    }
    return AuthResponse(
      success: false,
      message: data['message']?.toString() ?? '',
    );
  }
}
