import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static final AppStorage _singleton = AppStorage._internal();
  static SharedPreferences? _sharedPreferences;

  factory AppStorage() {
    return _singleton;
  }

  AppStorage._internal();
  static const String _kIsLoggedInKey = "isLoggedIn";

  static Future<void> initialize() async {
    _sharedPreferences = await SharedPreferences.getInstance();
  }

  static bool isLoggedIn() {
    return _sharedPreferences?.getBool(_kIsLoggedInKey) ?? false;
  }

  static Future<void> setLoggedIn(bool isLoggedIn) async {
    await _sharedPreferences?.setBool(_kIsLoggedInKey, isLoggedIn);
  }

  static Future<void> clearSession() async {
    await _sharedPreferences?.setBool(_kIsLoggedInKey, false);
  }
}