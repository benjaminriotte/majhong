import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  Future<SharedPreferences> get _prefs async => SharedPreferences.getInstance();

  Future<void> setInt(String key, int value) async {
    final prefs = await _prefs;
    await prefs.setInt(key, value);
  }

  Future<void> setDouble(String key, double value) async {
    final prefs = await _prefs;
    await prefs.setDouble(key, value);
  }

  Future<void> setString(String key, String value) async {
    final prefs = await _prefs;
    await prefs.setString(key, value);
  }

  Future<void> setBool(String key, bool value) async {
    final prefs = await _prefs;
    await prefs.setBool(key, value);
  }

  Future<int> getInt(String key, {int fallback = 0}) async {
    final prefs = await _prefs;
    return prefs.getInt(key) ?? fallback;
  }

  Future<double> getDouble(String key, {double fallback = 0}) async {
    final prefs = await _prefs;
    return prefs.getDouble(key) ?? fallback;
  }

  Future<String> getString(String key, {String fallback = ''}) async {
    final prefs = await _prefs;
    return prefs.getString(key) ?? fallback;
  }

  Future<bool> getBool(String key, {bool fallback = false}) async {
    final prefs = await _prefs;
    return prefs.getBool(key) ?? fallback;
  }
}
