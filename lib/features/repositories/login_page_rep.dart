import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LoginPageRep {
  Future<bool> userLogin(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('users');
    if (jsonString == null) return false;
    List decoded = jsonDecode(jsonString);
    List<Map<String, dynamic>> users = decoded.cast<Map<String, dynamic>>();

    final foundUser = users.firstWhere(
      (user) => user['email'] == email,
      orElse: () => {},
    );
    if (foundUser['password'] == password) {
      prefs.setString('current', jsonEncode(foundUser));
      return true;
    } else {
      return false;
    }
  }

  Future<bool> emailExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('users');

    if (jsonString == null) return false;

    List decoded = jsonDecode(jsonString);
    List<Map<String, dynamic>> users = decoded.cast<Map<String, dynamic>>();

    return users.any((user) => user['email'] == email);
  }
}
