import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ruang_sehat/features/auth/data/user_model.dart';

class AuthServices {
  static String baseUrl = dotenv.env['BASE_URL']!;
  static String authBaseUrl = '$baseUrl/auth';

  // Register
  static Future<http.Response> register(
    String name,
    String username,
    String password,
  ) async {
    final url = Uri.parse('$authBaseUrl/register');

    final body = {
      "name": name,
      "username": username,
      "password": password,
      "appSource": "kesehatan",
    };

    print("BODY REGISTER = $body");

    return await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode(body),
    );
  }

  // Login
  static Future<http.Response> login(
    String username,
    String password,
  ) async {
    final url = Uri.parse('$authBaseUrl/login');

    final body = {
      "username": username,
      "password": password,
      "appSource": "kesehatan",
    };

    print("BODY LOGIN = $body");

    return await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode(body),
    );
  }

  // Logout
  static Future<http.Response> logout() async {
    final url = Uri.parse('$authBaseUrl/logout');

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    return await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
  }

  // Get Profile
  static Future<UserModel> getProfile() async {
    final url = Uri.parse('$baseUrl/auth/profile');

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      final data = decoded['data'];
      return UserModel.fromJson(data);
    } else {
      throw Exception('Gagal mengabil profil');
    }
  }

  // Update Profile
  static Future<http.Response> updateProfile({
    required String name,
    required String username,
    String? password,
  }) async {
    final url = Uri.parse('$authBaseUrl/profile');

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    final body = {
      "name": name,
      "username": username,
      if (password != null && password.isNotEmpty) "password": password,
    };

    print("BODY UPDATE PROFILE = $body");

    return await http.put(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );
  }
}