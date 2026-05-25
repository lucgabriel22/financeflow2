import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _auth = AuthService();
  UserModel? _user;

  UserModel? get user => _user;
  bool get isLogged => _user != null;

  Future<bool> tryAutoLogin() async {
    _user = await _auth.getLoggedUser();
    notifyListeners();
    return isLogged;
  }

  Future<String?> login(String email, String password) async {
    final user = await _auth.login(email, password);
    if (user == null) return 'Email ou senha incorretos.';
    _user = user;
    notifyListeners();
    return null;
  }

  Future<String?> register(String name, String email, String password) async {
    final user = await _auth.register(name, email, password);
    if (user == null) return 'Email já cadastrado.';
    _user = user;
    notifyListeners();
    return null;
  }

  Future<void> updateName(String newName) async {
    if (_user == null) return;
    await _auth.updateName(_user!.id, newName);
    _user!.name = newName;
    notifyListeners();
  }

  Future<void> logout() async {
    await _auth.logout();
    _user = null;
    notifyListeners();
  }
}
