import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class UserStorage {
  static const String _usersKey = 'registered_users';

  static Future<bool> registerUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final users = await getUsers();
    
    // Check if email already exists
    if (users.any((u) => u.email == user.email)) {
      return false;
    }
    
    // Add new user with auto-generated ID
    final newUser = User(
      id: users.length + 1,
      username: user.username,
      email: user.email,
      password: user.password,
    );
    
    users.add(newUser);
    
    // Save to SharedPreferences
    final usersJson = users.map((u) => u.toMap()).toList();
    await prefs.setString(_usersKey, jsonEncode(usersJson));
    
    return true;
  }

  static Future<User?> loginUser(String email, String password) async {
    final users = await getUsers();
    
    try {
      return users.firstWhere(
        (user) => user.email == email && user.password == password,
      );
    } catch (e) {
      return null;
    }
  }

  static Future<List<User>> getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey);
    
    if (usersJson == null) return [];
    
    final List<dynamic> usersList = jsonDecode(usersJson);
    return usersList.map((json) => User.fromMap(json)).toList();
  }
}