import 'package:shared_preferences/shared_preferences.dart';

/// Persists and loads the remaining count on the device.
class CounterStorage {
  CounterStorage._();
  static const String _keyCount = 'reach_zero_count';
  static const int defaultCount = 100000000;

  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<int> getCount() async {
    await init();
    return _prefs?.getInt(_keyCount) ?? defaultCount;
  }

  static Future<void> setCount(int value) async {
    await init();
    await _prefs?.setInt(_keyCount, value);
  }
}
