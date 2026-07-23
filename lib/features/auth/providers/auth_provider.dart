import 'package:flutter/material.dart';
import 'package:ruang_sehat/features/auth/data/auth_services.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  // Provider Register
  Future<bool> register(String name, String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      // debug
      print('=== REGISTER REQUEST ===');
      print('name: $name');
      print('username: $username');
      print('password: $password');

      final response = await AuthServices.register(name, username, password);

      // debug
      print('=== REGISTER RESPONSE ===');
      print('status code: ${response.statusCode}');
      print('body: ${response.body}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        _successMessage = data['message'] ?? 'Registrasi berhasilaaa';
        return true;
      } else {
        if (data['errors'] != null && data['errors'].length > 0) {
          final firstError = data['errors'][0];
          _errorMessage = firstError['message'];
        } else {
          _errorMessage = data['message'] ?? 'Terjadi kesalahan';
        }
        return false;
      }
    } catch (error) {
      // debug
      print('=== REGISTER ERROR ===');
      print(error);

      _errorMessage = 'Terjadi kesalahan koneksi';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Provider Login
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    try {
      // debug
      print('=== LOGIN REQUEST ===');
      print('username: $username');
      print('password: $password');

      final response = await AuthServices.login(username, password);

      // debug
      print('=== LOGIN RESPONSE ===');
      print('status code: ${response.statusCode}');
      print('body: ${response.body}');

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        final token = data['data']['token'];

        // simpan token
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);

        _successMessage = data['message'] ?? "Login berhasil";
        return true;
      } else {
        if (data['errors'] != null && data['errors'].length > 0) {
          final firstError = data['errors'][0];
          _errorMessage = firstError['message'];
        } else {
          _errorMessage = data['message'] ?? 'Terjadi kesalahan';
        }
        return false;
      }
    } catch (error) {
      // debug
      print('=== LOGIN ERROR ===');
      print(error);

      _errorMessage = 'Terjadi kesalahan koneksi';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}