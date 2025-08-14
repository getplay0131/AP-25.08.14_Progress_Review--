import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SharedPrefsUtil {
  static Future<void> saveStringList(String key, List<String> values) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(key, values);
  }

  static Future<List<String>> loadStringList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }

  static Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  static Future<String?> loadString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  // JSON 인코딩 (예외 처리)
  static String? encodeJson(dynamic data) {
    try {
      return jsonEncode(data);
    } catch (e) {
      print('encodeJson error: $e');
      return null;
    }
  }

  // JSON 디코딩 (예외 처리)
  static dynamic decodeJson(String? jsonStr) {
    if (jsonStr == null) return null;
    try {
      return jsonDecode(jsonStr);
    } catch (e) {
      print('decodeJson error: $e');
      return null;
    }
  }
}
