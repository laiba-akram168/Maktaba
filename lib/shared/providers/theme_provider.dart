import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends AsyncNotifier<bool> {
  @override
  FutureOr<bool> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isDarkMode') ?? false;
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final currentState = state.value ?? false;
    final newState = !currentState;
    
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await prefs.setBool('isDarkMode', newState);
      return newState;
    });
  }
}

final themeProvider = AsyncNotifierProvider<ThemeNotifier, bool>(ThemeNotifier.new);
