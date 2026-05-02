// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'route_names.dart';
// import '../../features/splash/presentation/screens/splash_screen.dart';
// import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
// import '../../features/home/presentation/screens/home_screen.dart';
// import '../../features/quran/presentation/screens/surah_list_screen.dart';
// import '../../features/quran/presentation/screens/quran_reader_screen.dart';
// import '../../features/hadith/presentation/screens/hadith_screen.dart';
// import '../../features/library/presentation/screens/library_screen.dart';
// import '../../features/book_reader/presentation/screens/book_detail_screen.dart';
// import '../../features/book_reader/presentation/screens/pdf_reader_screen.dart';
// import '../../features/prayer_times/presentation/screens/prayer_times_screen.dart';
// import '../../features/mood_match/presentation/screens/mood_match_screen.dart';
// import '../../features/loans/presentation/screens/loans_screen.dart';
// import '../../features/settings/presentation/screens/settings_screen.dart';
// import '../../shared/widgets/bottom_nav_bar.dart';

// final appRouterProvider = Provider<GoRouter>((ref) {
//   return GoRouter(
//     initialLocation: RouteNames.splash,
//     routes: [
//       GoRoute(
//           path: RouteNames.splash, builder: (_, __) => const SplashScreen()),
//       GoRoute(
//           path: RouteNames.onboarding,
//           builder: (_, __) => const OnboardingScreen()),
//       ShellRoute(
//         builder: (ctx, state, child) => BottomNavShell(child: child),
//         routes: [
//           GoRoute(
//               path: RouteNames.home, builder: (_, __) => const HomeScreen()),
//           GoRoute(
//               path: RouteNames.quran,
//               builder: (_, __) => const SurahListScreen()),
//           GoRoute(
//             path: RouteNames.quranReader,
//             builder: (_, state) => QuranReaderScreen(
//               surahNumber: int.parse(state.pathParameters['id']!),
//             ),
//           ),
//           GoRoute(
//               path: RouteNames.hadith,
//               builder: (_, __) => const HadithScreen()),
//           GoRoute(
//               path: RouteNames.library,
//               builder: (_, __) => const LibraryScreen()),
//           GoRoute(
//             path: RouteNames.bookDetail,
//             builder: (_, state) => BookDetailScreen(
//               bookId: state.pathParameters['id']!,
//             ),
//           ),
//           GoRoute(
//             path: RouteNames.pdfReader,
//             builder: (_, state) => PdfReaderScreen(
//               pdfUrl: state.uri.queryParameters['url']!,
//               title: state.uri.queryParameters['title'] ?? '',
//             ),
//           ),
//           GoRoute(
//               path: RouteNames.prayer,
//               builder: (_, __) => const PrayerTimesScreen()),
//           GoRoute(
//               path: RouteNames.mood,
//               builder: (_, __) => const MoodMatchScreen()),
//           GoRoute(
//               path: RouteNames.loans, builder: (_, __) => const LoansScreen()),
//           GoRoute(
//               path: RouteNames.settings,
//               builder: (_, __) => const SettingsScreen()),
//         ],
//       ),
//     ],
//   );
// });
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:maktaba/shared/widgets/bottom_nav_bar.dart';
import 'route_names.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/quran/presentation/screens/surah_list_screen.dart';
import '../../features/quran/presentation/screens/quran_reader_screen.dart';
import '../../features/hadith/presentation/screens/hadith_screen.dart';
import '../../features/library/presentation/screens/library_screen.dart';
import '../../features/book_reader/presentation/screens/book_detail_screen.dart';
import '../../features/book_reader/presentation/screens/pdf_reader_screen.dart';
import '../../features/prayer_times/presentation/screens/prayer_times_screen.dart';
import '../../features/mood_match/presentation/screens/mood_match_screen.dart';
import '../../features/loans/presentation/screens/loans_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/library/presentation/screens/islam_house_explorer_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: RouteNames.splash,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (ctx, state, child) => MaktabaBottomNav(child: child),
        routes: [
          GoRoute(
              path: RouteNames.home, builder: (_, __) => const HomeScreen()),
          GoRoute(
              path: RouteNames.quran,
              builder: (_, __) => const SurahListScreen()),
          GoRoute(
            path: RouteNames.quranReader,
            builder: (_, state) => QuranReaderScreen(
              surahNumber: int.tryParse(state.pathParameters['id'] ?? '1') ?? 1,
            ),
          ),
          GoRoute(
              path: RouteNames.hadith,
              builder: (_, __) => const HadithScreen()),
          GoRoute(
              path: RouteNames.library,
              builder: (_, __) => const LibraryScreen()),
          GoRoute(
            path: RouteNames.bookDetail,
            builder: (_, state) =>
                BookDetailScreen(bookId: state.pathParameters['id'] ?? ''),
          ),
          GoRoute(
            path: RouteNames.pdfReader,
            builder: (_, state) => PdfReaderScreen(
              pdfUrl: state.uri.queryParameters['url'] ?? '',
              title: state.uri.queryParameters['title'] ?? '',
              // bookId:   state.uri.queryParameters['bookId'] ?? '',
            ),
          ),
          GoRoute(
              path: RouteNames.prayer,
              builder: (_, __) => const PrayerTimesScreen()),
          GoRoute(
              path: RouteNames.mood,
              builder: (_, __) => const MoodMatchScreen()),
          GoRoute(
              path: RouteNames.loans, builder: (_, __) => const LoansScreen()),
          GoRoute(
              path: RouteNames.settings,
              builder: (_, __) => const SettingsScreen()),
          GoRoute(
            path: RouteNames.islamHouseExplorer,
            builder: (_, __) => const IslamHouseExplorerScreen(),
          ),
        ],
      ),
    ],
  );
});
