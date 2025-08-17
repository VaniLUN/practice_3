import 'package:shared_preferences/shared_preferences.dart';

class SplashRep {
  Future<bool> isLogined() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('current');
    if (jsonString != null) {
      return true;
    } else {
      return false;
    }
  }
}
