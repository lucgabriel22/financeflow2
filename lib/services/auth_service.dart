import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/user.dart';
import 'database_service.dart';

class AuthService {
  final DatabaseService _db = DatabaseService();
  static const _keyUserId = 'userId';
  static const _keyUserName = 'userName';
  static const _keyUserEmail = 'userEmail';

  Future<UserModel?> login(String email, String password) async {
    final user = await _db.getUserByEmail(email);
    if (user == null || user.password != password) return null;
    await _saveSession(user);
    return user;
  }

  Future<UserModel?> register(String name, String email, String password) async {
    final existing = await _db.getUserByEmail(email);
    if (existing != null) return null;
    final user = UserModel(
      id: const Uuid().v4(),
      name: name,
      email: email,
      password: password,
    );
    await _db.insertUser(user);
    await _saveSession(user);
    return user;
  }

  Future<void> _saveSession(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserId, user.id);
    await prefs.setString(_keyUserName, user.name);
    await prefs.setString(_keyUserEmail, user.email);
  }

  Future<UserModel?> getLoggedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_keyUserId);
    if (id == null) return null;
    return UserModel(
      id: id,
      name: prefs.getString(_keyUserName) ?? '',
      email: prefs.getString(_keyUserEmail) ?? '',
      password: '',
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<void> updateName(String userId, String newName) async {
    await _db.updateUserName(userId, newName);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, newName);
  }
}
