import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthService extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    // Dummy auth: accept any non-empty
    if (email.isNotEmpty && password.length >= 6) {
      _user = UserModel(
        name: email.split('@').first,
        email: email,
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (name.isNotEmpty && email.contains('@') && password.length >= 6) {
      _user = UserModel(name: name, email: email);
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
