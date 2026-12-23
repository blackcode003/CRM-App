
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers who is signed in, even after the app is closed.
class SessionService {
  static const _key = 'logged_in_mobile';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key) != null;
  }

  static Future<void> login(String mobile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mobile);
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}