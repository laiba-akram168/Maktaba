import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router/app_router.dart';
import 'core/constants/app_colors.dart';
import 'shared/providers/theme_provider.dart';
import 'shared/providers/hive_provider.dart';

class MaktabaApp extends ConsumerWidget {
  const MaktabaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeAsync = ref.watch(themeProvider);
    final hiveAsync = ref.watch(hiveInitProvider);

    // If Hive is still initializing, show loading
    if (hiveAsync.isLoading) {
      return _buildLoadingScreen();
    }

    return themeAsync.when(
      data: (isDark) => MaterialApp.router(
        title: 'Maktaba',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(Brightness.light),
        darkTheme: _buildTheme(Brightness.dark),
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
        routerConfig: router,
      ),
      loading: () => _buildLoadingScreen(),
      error: (err, stack) => MaterialApp.router(
        title: 'Maktaba',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(Brightness.light),
        darkTheme: _buildTheme(Brightness.dark),
        themeMode: ThemeMode.system,
        routerConfig: router,
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.inkDark,
        body: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold),
          ),
        ),
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: isLight ? AppColors.cream : AppColors.inkDark,
      primaryColor: AppColors.gold,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.gold,
        brightness: brightness,
      ),
      textTheme: GoogleFonts.dmSansTextTheme().copyWith(
        displayLarge:
            GoogleFonts.amiri(fontSize: 48, fontWeight: FontWeight.w700),
        headlineMedium:
            GoogleFonts.amiri(fontSize: 24, fontWeight: FontWeight.w700),
        titleLarge:
            GoogleFonts.amiri(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      useMaterial3: true,
    );
  }
}
