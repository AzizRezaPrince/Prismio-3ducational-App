import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class OfflineDataRepository {
  static const String _offlineDataKey = 'offline_data';
  late SharedPreferences _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveOfflineData(Map<String, dynamic> data) async {
    final jsonData = jsonEncode(data);
    await _prefs.setString(_offlineDataKey, jsonData);
  }

  Map<String, dynamic>? getOfflineData() {
    final jsonData = _prefs.getString(_offlineDataKey);
    if (jsonData != null) {
      return jsonDecode(jsonData);
    }
    return null;
  }

  Future<void> clearOfflineData() async {
    await _prefs.remove(_offlineDataKey);
  }

  Future<void> syncOfflineData() async {
    final data = getOfflineData();
    if (data != null) {
      // TODO: Implement sync logic with backend
      await clearOfflineData();
    }
  }

  bool hasOfflineData() {
    return _prefs.containsKey(_offlineDataKey);
  }
}
