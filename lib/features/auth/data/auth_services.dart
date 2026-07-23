import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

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
}