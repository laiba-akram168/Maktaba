import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  final SharedPreferences _prefs;

  PrefsService(this._prefs);

  static const String _isDarkModeKey = 'is_dark_mode';
  static const String _onboardingCompleteKey = 'onboarding_complete';

  bool get isDarkMode => _prefs.getBool(_isDarkModeKey) ?? false;
  Future<void> setDarkMode(bool value) => _prefs.setBool(_isDarkModeKey, value);

  bool get isOnboardingComplete => _prefs.getBool(_onboardingCompleteKey) ?? false;
  Future<void> setOnboardingComplete(bool value) =>
      _prefs.setBool(_onboardingCompleteKey, value);
}
