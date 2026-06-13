import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/user_profile.dart';

class ProfileService {

  static const String baseUrl =
      "http://localhost:8080";

  static Future<UserProfile> getProfile(
      String username) async {

    final response = await http.get(
      Uri.parse(
        "$baseUrl/api/profile/$username",
      ),
    );

    if (response.statusCode == 200) {
      return UserProfile.fromJson(
        jsonDecode(response.body),
      );
    }

    throw Exception(
      "Failed to load profile",
    );
  }
}