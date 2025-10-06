import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  String? _email;

  bool get isAuthenticated => _isAuthenticated;
  String? get email => _email;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (email == 'devcooper@gmail.com' && password == '123456') {
      _isAuthenticated = true;
      _email = email;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _isAuthenticated = false;
    _email = null;
    notifyListeners();
  }
}
