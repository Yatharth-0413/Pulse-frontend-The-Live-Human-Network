import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = 'http://localhost:8080';

  static const String tokenKey = 'jwt_token';

  static const String usernameKey = 'username';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.containsKey(tokenKey);
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(usernameKey);
  }

  static Future<void> saveAuth(String token, String username) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(tokenKey, token);

    await prefs.setString(usernameKey, username);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(tokenKey);
    await prefs.remove(usernameKey);
  }

  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/login'),

      headers: {'Content-Type': 'application/json'},

      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    final error = jsonDecode(response.body);

    throw Exception(error["message"]);

    // return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> register(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/auth/register'),

      headers: {'Content-Type': 'application/json'},

      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    final error = jsonDecode(response.body);

    throw Exception(error["message"]);

    // return jsonDecode(response.body);
  }
}
