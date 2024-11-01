// lib/services/shared_pref_service.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_management_frontend/model/respository/login_repository.dart';
import 'package:task_management_frontend/model/service/api_service/auth_service.dart';

class SharedPrefService {
  static const String _accessTokenKey = 'access_token';
  final LoginRepository _loginRepository = LoginRepository(AuthService());

  Future<void> saveAccessToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenKey, token);
  }

  Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accessTokenKey);
  }

  Future<void> clearAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessTokenKey);
  }

  Future<bool> isTokenValid() async {
    try {
      final token = await getAccessToken();
      if (token == null) return false;
      return await _loginRepository.verifyToken(token);
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }
}
