import 'dart:convert';

import 'package:mobile_app3/features/repositories/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignupPageRep {
  Future<void> userSignup(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final userMap = user.toMap();
    final jsonString = prefs.getString('users');
    //final jsonStringCurrent = prefs.getString('Current');
    List<Map<String, dynamic>> users = [];
    //Map<String, dynamic> current;
    if (jsonString != null) {
      List decoded = jsonDecode(jsonString);

      users = decoded.cast<Map<String, dynamic>>();
    }
    //current = userMap;
    users.add(userMap);
    prefs.setString('users', jsonEncode(users));
    prefs.setString('current', jsonEncode(userMap));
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
