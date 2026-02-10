import 'dart:async';

class AuthService {
  // Fake login: accepts any non-empty credentials and simulates network delay.
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return email.isNotEmpty && password.isNotEmpty;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}

final authService = AuthService();
