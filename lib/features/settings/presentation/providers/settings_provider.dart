import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, bool>((ref) {
  return ThemeModeNotifier();
});

class ThemeModeNotifier extends StateNotifier<bool> {
  ThemeModeNotifier() : super(false) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('dark_mode') ?? false;
  }

  Future<void> toggle() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', state);
  }
}

final prayerNotifProvider = StateNotifierProvider<BoolPrefNotifier, bool>(
    (ref) => BoolPrefNotifier('prayer_notif', defaultValue: true));

final readingReminderProvider = StateNotifierProvider<BoolPrefNotifier, bool>(
    (ref) => BoolPrefNotifier('reading_reminder', defaultValue: false));

final arabicFontSizeProvider =
    StateNotifierProvider<DoublePrefNotifier, double>(
        (ref) => DoublePrefNotifier('arabic_font_size', defaultValue: 24.0));

class BoolPrefNotifier extends StateNotifier<bool> {
  final String key;
  BoolPrefNotifier(this.key, {required bool defaultValue})
      : super(defaultValue) {
    _load();
  }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(key) ?? state;
  }

  Future<void> toggle() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, state);
  }
}

class DoublePrefNotifier extends StateNotifier<double> {
  final String key;
  DoublePrefNotifier(this.key, {required double defaultValue})
      : super(defaultValue) {
    _load();
  }
  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getDouble(key) ?? state;
  }

  Future<void> set(double value) async {
    state = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(key, value);
  }
}
