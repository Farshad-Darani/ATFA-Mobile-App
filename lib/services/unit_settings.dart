import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Unit preferences shared by Settings and Live Data; changes apply immediately.
class UnitSettings {
  static final UnitSettings _instance = UnitSettings._internal();
  factory UnitSettings() => _instance;
  UnitSettings._internal();

  static const _celsiusKey = 'useCelsius';
  static const _kmhKey = 'useKmh';

  final ValueNotifier<bool> useCelsius = ValueNotifier(true);
  final ValueNotifier<bool> useKmh = ValueNotifier(true);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    useCelsius.value = prefs.getBool(_celsiusKey) ?? true;
    useKmh.value = prefs.getBool(_kmhKey) ?? true;
  }

  Future<void> setCelsius(bool value) async {
    useCelsius.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_celsiusKey, value);
  }

  Future<void> setKmh(bool value) async {
    useKmh.value = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kmhKey, value);
  }
}
