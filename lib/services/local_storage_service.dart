import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LocalStorageService {
  static SharedPreferences? _prefs;
  static const String _currencyDataKey = 'currency_data';
  static const String _conversionHistoryKey = 'conversion_history';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Currency data
  static Future<void> saveCurrencyData(Map<String, dynamic> data) async {
    if (_prefs != null) {
      await _prefs!.setString(_currencyDataKey, jsonEncode(data));
    }
  }

  static Map<String, dynamic>? getCurrencyData() {
    if (_prefs != null) {
      final data = _prefs!.getString(_currencyDataKey);
      if (data != null) {
        return jsonDecode(data) as Map<String, dynamic>;
      }
    }
    return null;
  }

  // Conversion history
  static Future<void> saveConversionHistory(List<Map<String, dynamic>> history) async {
    if (_prefs != null) {
      await _prefs!.setString(_conversionHistoryKey, jsonEncode(history));
    }
  }

  static List<Map<String, dynamic>> getConversionHistory() {
    if (_prefs != null) {
      final data = _prefs!.getString(_conversionHistoryKey);
      if (data != null) {
        return List<Map<String, dynamic>>.from(
          (jsonDecode(data) as List).map((e) => e as Map<String, dynamic>),
        );
      }
    }
    return [];
  }

  static Future<void> addToHistory(Map<String, dynamic> conversion) async {
    final history = getConversionHistory();
    history.insert(0, conversion);
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }
    await saveConversionHistory(history);
  }
}


