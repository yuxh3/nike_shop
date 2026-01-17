import 'package:shared_preferences/shared_preferences.dart';

class OnBoardHelper {
  static const String _keySeen = "onBoard";

  static Future<bool> hasSeenOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySeen) ?? false;
  }

  // 标记为已看过
  static Future<void> markOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySeen, true);
  }

}