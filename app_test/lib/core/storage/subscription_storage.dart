import 'package:shared_preferences/shared_preferences.dart';

class SubscriptionStorage {
  static const _key = 'is_subscribed';
  static bool isSubscribed = false;

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    isSubscribed = prefs.getBool(_key) ?? false;
  }

  static Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
    isSubscribed = true;
  }
}
