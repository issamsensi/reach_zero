import 'package:shared_preferences/shared_preferences.dart';

class CounterService {
  static const String _keyCounter = 'counter_value';
  static const int _initialValue = 1000000;

  Future<int> loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyCounter) ?? _initialValue;
  }

  Future<void> saveCounter(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyCounter, value);
  }

  int get initialValue => _initialValue;
}
