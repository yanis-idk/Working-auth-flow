import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/auth_state.dart';
import '../services/auth_api.dart';
import '../services/api_client.dart';

class AuthNotifier extends Notifier<AuthState> {
  final _api = AuthApi();

  @override
  AuthState build() => AuthState(isLoggedIn: false);

Future<bool> register(String username, String password) async {
  state = AuthState(isLoggedIn: false, isLoading: true);
  try {
    await _api.register(username, password);
    state = AuthState(isLoggedIn: false, isLoading: false);
    return true;
  } catch (e) {
    print('REAL ERROR: $e'); // ← temporary, remove once fixed
    if (e is DioException) {
      print('Response data: ${e.response?.data}');
      print('Status code: ${e.response?.statusCode}');
    }
    state = AuthState(isLoggedIn: false, isLoading: false, error: 'Registration failed — username may be taken');
    return false;
  }
}

  Future<bool> login(String username, String password) async {
    state = AuthState(isLoggedIn: false, isLoading: true);
    try {
      final token = await _api.login(username, password);
      await storage.write(key: 'auth_token', value: token);
      await storage.write(key: 'username', value: username);
      state = AuthState(isLoggedIn: true, username: username, token: token);
      return true;
    } catch (e) {
      state = AuthState(isLoggedIn: false, isLoading: false, error: 'Invalid username or password');
      return false;
    }
  }

  Future<void> logout() async {
    await storage.delete(key: 'auth_token');
    await storage.delete(key: 'username');
    state = AuthState(isLoggedIn: false);
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);