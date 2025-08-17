import 'dart:convert';

import 'package:mobile_app3/features/repositories/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePageRep {
  Future<void> removeCurrent() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current');
  }

  Future<bool> subscribe() async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    if (currentString == null) return false;

    final Map<String, dynamic> currentMap = jsonDecode(currentString);
    final String email = currentMap['email'];

    final bool currentStatus = currentMap['isSubscribed'] ?? false;
    final bool newStatus = !currentStatus;
    currentMap['isSubscribed'] = newStatus;

    await prefs.setString('current', jsonEncode(currentMap));

    final usersString = prefs.getString('users');
    if (usersString == null) return false;

    final List<dynamic> usersList = jsonDecode(usersString);
    final updatedUsersList = usersList.map((user) {
      if (user['email'] == email) {
        user['isSubscribed'] = newStatus;
      }
      return user;
    }).toList();

    await prefs.setString('users', jsonEncode(updatedUsersList));

    return newStatus;
  }

  Future<bool> isSubscribed() async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    if (currentString == null) return false;
    final Map<String, dynamic> currentMap = jsonDecode(currentString);
    if (currentMap['isSubscribed'] == true) {
      return true;
    } else {
      return false;
    }
  }

  Future<User> getInformation() async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    final Map<String, dynamic> currentMap = jsonDecode(currentString!);
    final User user = User.fromMap(currentMap);

    return user;
  }

  Future<void> setInformation(User updatedUser) async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    if (currentString == null) return;

    final currentMap = jsonDecode(currentString) as Map<String, dynamic>;

    currentMap['firstName'] = updatedUser.firstName;
    currentMap['lastName'] = updatedUser.lastName;
    currentMap['birthDate'] = updatedUser.birthDate;
    currentMap['about'] = updatedUser.about;

    await prefs.setString('current', jsonEncode(currentMap));

    final String? usersJson = prefs.getString('users');
    List<Map<String, dynamic>> usersList = [];

    if (usersJson != null) {
      final List decoded = jsonDecode(usersJson);
      usersList = decoded.cast<Map<String, dynamic>>();
    }

    final updatedUsers = usersList.map((userMap) {
      if (userMap['email'] == updatedUser.email) {
        userMap['firstName'] = updatedUser.firstName;
        userMap['lastName'] = updatedUser.lastName;
        userMap['birthDate'] = updatedUser.birthDate;
        userMap['about'] = updatedUser.about;
      }
      return userMap;
    }).toList();

    await prefs.setString('users', jsonEncode(updatedUsers));
  }

  Future<void> updatePassword(String newPassword) async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    if (currentString == null) return;

    final currentMap = jsonDecode(currentString) as Map<String, dynamic>;
    final email = currentMap['email'];

    currentMap['password'] = newPassword;
    await prefs.setString('current', jsonEncode(currentMap));

    final usersJson = prefs.getString('users');
    if (usersJson != null) {
      final List<dynamic> decoded = jsonDecode(usersJson);
      final updatedUsers = decoded.map((userMap) {
        if (userMap['email'] == email) {
          userMap['password'] = newPassword;
        }
        return userMap;
      }).toList();

      await prefs.setString('users', jsonEncode(updatedUsers));
    }
  }

  Future<bool> checkPassword(String passwordToCheck) async {
    final prefs = await SharedPreferences.getInstance();

    final currentString = prefs.getString('current');
    if (currentString == null) return false;

    final Map<String, dynamic> currentMap = jsonDecode(currentString);
    final savedPassword = currentMap['password'];

    return savedPassword == passwordToCheck;
  }

  Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();

    final String? currentJson = prefs.getString('current');
    if (currentJson == null) return;

    final Map<String, dynamic> currentMap = jsonDecode(currentJson);
    final String currentEmail = currentMap['email'];

    final String? usersJson = prefs.getString('users');
    if (usersJson != null) {
      final List decoded = jsonDecode(usersJson);
      final List<Map<String, dynamic>> usersList =
          decoded.cast<Map<String, dynamic>>();

      final updatedUsers =
          usersList.where((user) => user['email'] != currentEmail).toList();

      await prefs.setString('users', jsonEncode(updatedUsers));
    }

    await prefs.remove('current');
  }
}
