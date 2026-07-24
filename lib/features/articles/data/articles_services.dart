import 'dart:convert';
import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'package:ruang_sehat/features/articles/data/articles_model.dart';

class ArticleServices {
  static final String baseUrl = dotenv.env['BASE_URL']!;
  static final String articleBaseUrl = '$baseUrl/article';

  // helper private
  static Future<dynamic> _getRequest(String endpoint) async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString('token');

    if (token == null) {
      throw Exception('Token tidak ditemukan');
    }

    final url = Uri.parse('$articleBaseUrl$endpoint');

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    dynamic decoded;

    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      throw Exception('Format response tidak valid');
    }

    return decoded['data'];
  }

  // get all articles
  static Future<List<ArticlesModel>> getArticles() async {
    final data = await _getRequest('');

    final List articles = data['articles'] ?? [];

    return articles.map((e) => ArticlesModel.fromJson(e)).toList();
  }

  // get my articles
  static Future<List<ArticlesModel>> getMyArticles() async {
    final data = await _getRequest('/user');

    final List articles = data['articles'] ?? [];

    return articles.map((e) => ArticlesModel.fromJson(e)).toList();
  }

  // get detail article
  static Future<ArticlesModel> getDetailArticle(String id) async {
    final data = await _getRequest('/$id');

    return ArticlesModel.fromJson(data);
  }

  // create article
  static Future<http.StreamedResponse> createArtikel(
    File image,
    String title,
    String description,
    String category,
  ) async {
    final uri = Uri.parse('$articleBaseUrl/create');

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    var request = http.MultipartRequest('POST', uri);
    request.headers['Authorization'] = 'Bearer $token';

    request.fields['title'] = title;
    request.fields['description'] = description;
    request.fields['date'] = DateTime.now().toIso8601String();
    request.fields['category'] = category;
    request.files.add(await http.MultipartFile.fromPath('image', image.path));

    return await request.send();
  }

  // update article
  static Future<http.StreamedResponse> updateArtikel(
    String id, {
    File? image,
    String? title,
    String? description,
    String? category,
  }) async {
    final uri = Uri.parse('$articleBaseUrl/update/$id');

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    var request = http.MultipartRequest('PUT', uri);
    request.headers['Authorization'] = 'Bearer $token';

    if (title != null && title.isNotEmpty) {
      request.fields['title'] = title;
    }
    if (description != null && description.isNotEmpty) {
      request.fields['description'] = description;
    }
    if (category != null && category.isNotEmpty) {
      request.fields['category'] = category;
    }
    if (image != null) {
      request.files.add(await http.MultipartFile.fromPath('image', image.path));
    }

    return await request.send();
  }
}