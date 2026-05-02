// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:maktaba/shared/widgets/ornament_divider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/router/route_names.dart';
// import '../../../../shared/widgets/shared_widgets.dart';

// class OnboardingScreen extends StatefulWidget {
//   const OnboardingScreen({super.key});
//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   final _pageController = PageController();
//   int _currentPage = 0;

//   static const _pages = [
//     _OBPage(
//       arabicText: 'اقْرَأْ',
//       title: 'Your Islamic library',
//       subtitle:
//           'Organise your entire collection of Islamic books — from Quran and Hadith to Seerah and Fiqh — all in one beautiful place.',
//       icon: Icons.auto_stories_rounded,
//       color: AppColors.gold,
//     ),
//     _OBPage(
//       arabicText: 'عِلْم',
//       title: 'Quran & Hadith at your fingertips',
//       subtitle:
//           'Read the full Quran offline. Listen to recitations. Browse 17,000+ verified hadiths from Bukhari, Muslim, and more.',
//       icon: Icons.menu_book_rounded,
//       color: AppColors.sage,
//     ),
//     _OBPage(
//       arabicText: 'وَقْت',
//       title: 'Never miss a prayer',
//       subtitle:
//           'Live prayer times for your city. Daily reminders. Hijri calendar. Your spiritual practice, supported.',
//       icon: Icons.access_time_rounded,
//       color: AppColors.rust,
//     ),
//   ];

//   void _next() {
//     if (_currentPage < _pages.length - 1) {
//       _pageController.nextPage(
//           duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
//     } else {
//       _finish();
//     }
//   }

//   Future<void> _finish() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('seen_onboarding', true);
//     if (mounted) context.go(RouteNames.home);
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.cream,
//       body: SafeArea(
//         child: Column(children: [
//           // Skip
//           Align(
//               alignment: Alignment.centerRight,
//               child: Padding(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                 child: TextButton(
//                   onPressed: _finish,
//                   child: Text('Skip',
//                       style: TextStyle(color: AppColors.muted, fontSize: 13)),
//                 ),
//               )),

//           // Pages
//           Expanded(
//             child: PageView.builder(
//               controller: _pageController,
//               onPageChanged: (i) => setState(() => _currentPage = i),
//               itemCount: _pages.length,
//               itemBuilder: (ctx, i) => _OnboardPage(page: _pages[i]),
//             ),
//           ),

//           // Dots + button
//           Padding(
//             padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
//             child: Column(children: [
//               // Dots
//               Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: List.generate(
//                     _pages.length,
//                     (i) => AnimatedContainer(
//                       duration: const Duration(milliseconds: 250),
//                       margin: const EdgeInsets.symmetric(horizontal: 4),
//                       width: _currentPage == i ? 20 : 6,
//                       height: 6,
//                       decoration: BoxDecoration(
//                         color: _currentPage == i
//                             ? AppColors.gold
//                             : AppColors.border,
//                         borderRadius: BorderRadius.circular(3),
//                       ),
//                     ),
//                   )),
//               const SizedBox(height: 24),
//               // Button
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _next,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.gold,
//                     foregroundColor: Colors.white,
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(50)),
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     elevation: 0,
//                   ),
//                   child: Text(
//                     _currentPage == _pages.length - 1
//                         ? 'Get started'
//                         : 'Continue',
//                     style: const TextStyle(
//                         fontFamily: 'Amiri',
//                         fontSize: 18,
//                         fontWeight: FontWeight.w700),
//                   ),
//                 ),
//               ),
//             ]),
//           ),
//         ]),
//       ),
//     );
//   }
// }

// class _OnboardPage extends StatelessWidget {
//   final _OBPage page;
//   const _OnboardPage({required this.page});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 36),
//       child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
//         // Arabic word
//         Text(page.arabicText,
//             style: TextStyle(
//                 fontFamily: 'Amiri',
//                 fontSize: 64,
//                 fontWeight: FontWeight.w700,
//                 color: page.color,
//                 height: 1.2),
//             textDirection: TextDirection.rtl),
//         const SizedBox(height: 8),
//         const OrnamentDivider(),
//         const SizedBox(height: 40),
//         // Icon circle
//         Container(
//           width: 100,
//           height: 100,
//           decoration: BoxDecoration(
//             color: page.color.withOpacity(0.1),
//             shape: BoxShape.circle,
//             border: Border.all(color: page.color.withOpacity(0.25), width: 0.5),
//           ),
//           child: Icon(page.icon, size: 44, color: page.color),
//         ),
//         const SizedBox(height: 36),
//         Text(page.title,
//             style: const TextStyle(
//                 fontFamily: 'Amiri',
//                 fontSize: 26,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.ink),
//             textAlign: TextAlign.center),
//         const SizedBox(height: 16),
//         Text(page.subtitle,
//             style: const TextStyle(
//                 fontSize: 14, color: AppColors.muted, height: 1.7),
//             textAlign: TextAlign.center),
//       ]),
//     );
//   }
// }

// class _OBPage {
//   final String arabicText, title, subtitle;
//   final IconData icon;
//   final Color color;
//   const _OBPage(
//       {required this.arabicText,
//       required this.title,
//       required this.subtitle,
//       required this.icon,
//       required this.color});
// }
// lib/features/onboarding/presentation/screens/onboarding_screen.dart
//
// Maktaba — Onboarding Screen  (complete, production-ready)
// ─────────────────────────────────────────────────────────────────────────
// 3 rich slides:
//   Slide 1 → Library   : Animated bookshelf — 6 colour-coded book spines
//   Slide 2 → Knowledge : Stacked feature cards for Quran + Hadith + Daily
//   Slide 3 → Prayer    : Animated circular prayer clock (CustomPainter)
//
// Each slide has:
//   • Large Arabic word with shimmer sweep
//   • Custom Flutter-drawn illustration (zero image assets needed)
//   • Title + subtitle
//   • 3 feature chips that fade in one by one
//
// Bottom bar:
//   • Animated pill-dot page indicator
//   • "Continue" / "Get started" CTA with coloured drop shadow
//   • "Swipe to explore" hint
//
// Top bar: app wordmark · step counter · Skip
//
// On finish → sets SharedPreferences 'seen_onboarding' = true → /home
// ─────────────────────────────────────────────────────────────────────────

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_names.dart';

// ══════════════════════════════════════════════════════════════════════════
// DATA MODEL
// ══════════════════════════════════════════════════════════════════════════
class _SlideData {
  final String arabicWord, arabicMeaning, title, subtitle;
  final List<_Feat> features;
  final Color accent, bgStart, bgEnd;

  const _SlideData({
    required this.arabicWord,
    required this.arabicMeaning,
    required this.title,
    required this.subtitle,
    required this.features,
    required this.accent,
    required this.bgStart,
    required this.bgEnd,
  });
}

class _Feat {
  final IconData icon;
  final String label;
  const _Feat(this.icon, this.label);
}

const _slides = [
  _SlideData(
    arabicWord: 'مَكْتَبَة',
    arabicMeaning: 'Library',
    title: 'Your Islamic library, beautifully organised',
    subtitle:
        'Every book you own — from Quran to Fiqh, Seerah to Tasawwuf — tracked, organised, and always at hand.',
    accent: AppColors.gold,
    bgStart: Color(0xFFFAF6EE),
    bgEnd: Color(0xFFF5EDE0),
    features: [
      _Feat(Icons.auto_stories_rounded,
          'Add any Islamic book to your collection'),
      _Feat(Icons.filter_list_rounded,
          'Filter by Fiqh, Hadith, Tafsir, Seerah & more'),
      _Feat(
          Icons.swap_horiz_rounded, 'Track loans with a built-in guilt meter'),
    ],
  ),
  _SlideData(
    arabicWord: 'عِلْم',
    arabicMeaning: 'Knowledge',
    title: 'Quran & Hadith at your fingertips',
    subtitle:
        'Read the full Quran offline with audio recitation. Browse 17,000+ verified hadiths. A verse and hadith every day.',
    accent: AppColors.sage,
    bgStart: Color(0xFFF0F5EE),
    bgEnd: Color(0xFFE4EEDF),
    features: [
      _Feat(Icons.menu_book_rounded, 'Full Quran offline — no internet needed'),
      _Feat(Icons.headphones_rounded, 'Listen to recitations by top Qaris'),
      _Feat(Icons.format_list_bulleted,
          '17,000+ hadiths — Bukhari, Muslim & more'),
    ],
  ),
  _SlideData(
    arabicWord: 'صَلاة',
    arabicMeaning: 'Prayer',
    title: 'Never miss a prayer, never lose a moment',
    subtitle:
        'Live prayer times for your city. Hijri calendar. Daily reading streaks. Your spiritual life, lovingly supported.',
    accent: AppColors.rust,
    bgStart: Color(0xFFF5EEEA),
    bgEnd: Color(0xFFEEE0D8),
    features: [
      _Feat(Icons.access_time_rounded, 'Accurate prayer times for any city'),
      _Feat(Icons.calendar_today_rounded, 'Hijri date shown every day'),
      _Feat(Icons.local_fire_department,
          'Daily reading streak to keep you going'),
    ],
  ),
];

// ══════════════════════════════════════════════════════════════════════════
// SCREEN
// ══════════════════════════════════════════════════════════════════════════
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final _pageCtrl = PageController();
  int _page = 0;

  // Per-slide entry sequence
  late AnimationController _seq;
  late Animation<double> _arabicOpacity,
      _illOpacity,
      _illScale,
      _titleOpacity,
      _chip1,
      _chip2,
      _chip3;
  late Animation<Offset> _arabicSlide, _titleSlide;

  // Continuous shimmer on arabic word
  late AnimationController _shimCtrl;
  late Animation<double> _shimAnim;

  // Subtle breathing on illustration
  late AnimationController _breathCtrl;
  late Animation<double> _breathAnim;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));

    _seq = AnimationController(
        duration: const Duration(milliseconds: 960), vsync: this);

    _shimCtrl = AnimationController(
        duration: const Duration(milliseconds: 2400), vsync: this)
      ..repeat();
    _shimAnim = Tween<double>(begin: -1.0, end: 2.0)
        .animate(CurvedAnimation(parent: _shimCtrl, curve: Curves.easeInOut));

    _breathCtrl = AnimationController(
        duration: const Duration(milliseconds: 3200), vsync: this)
      ..repeat(reverse: true);
    _breathAnim = Tween<double>(begin: 0.97, end: 1.03)
        .animate(CurvedAnimation(parent: _breathCtrl, curve: Curves.easeInOut));

    _buildAnims();
    _seq.forward();
  }

  void _buildAnims() {
    _arabicOpacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.00, 0.35, curve: Curves.easeOut)));
    _arabicSlide =
        Tween<Offset>(begin: const Offset(0, -0.25), end: Offset.zero).animate(
            CurvedAnimation(
                parent: _seq,
                curve: const Interval(0.00, 0.35, curve: Curves.easeOutCubic)));

    _illOpacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.15, 0.50, curve: Curves.easeOut)));
    _illScale = Tween<double>(begin: 0.80, end: 1.0).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.15, 0.50, curve: Curves.easeOutBack)));

    _titleOpacity = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.40, 0.65, curve: Curves.easeOut)));
    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _seq,
            curve: const Interval(0.40, 0.65, curve: Curves.easeOutCubic)));

    _chip1 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.58, 0.75, curve: Curves.easeOut)));
    _chip2 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.68, 0.85, curve: Curves.easeOut)));
    _chip3 = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _seq,
        curve: const Interval(0.78, 0.95, curve: Curves.easeOut)));
  }

  void _onPageChanged(int p) {
    setState(() => _page = p);
    _seq.forward(from: 0);
  }

  void _next() {
    if (_page < _slides.length - 1) {
      _pageCtrl.nextPage(
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeInOutCubic);
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('seen_onboarding', true);
    if (mounted) context.go(RouteNames.home);
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _seq.dispose();
    _shimCtrl.dispose();
    _breathCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_page];
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 480),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [slide.bgStart, slide.bgEnd],
          ),
        ),
        child: SafeArea(
            child: Column(children: [
          _TopBar(
              page: _page,
              total: _slides.length,
              accent: slide.accent,
              onSkip: _finish),
          Expanded(
            child: PageView.builder(
              controller: _pageCtrl,
              onPageChanged: _onPageChanged,
              itemCount: _slides.length,
              itemBuilder: (_, i) => _SlideBody(
                slide: _slides[i],
                index: i,
                seq: _seq,
                shimAnim: _shimAnim,
                breathAnim: _breathAnim,
                arabicOpacity: _arabicOpacity,
                arabicSlide: _arabicSlide,
                illOpacity: _illOpacity,
                illScale: _illScale,
                titleOpacity: _titleOpacity,
                titleSlide: _titleSlide,
                chip1: _chip1,
                chip2: _chip2,
                chip3: _chip3,
              ),
            ),
          ),
          _BottomBar(
            page: _page,
            total: _slides.length,
            accent: slide.accent,
            onNext: _next,
          ),
        ])),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════
// TOP BAR
// ══════════════════════════════════════════════════════════════════════════
class _TopBar extends StatelessWidget {
  final int page, total;
  final Color accent;
  final VoidCallback onSkip;
  const _TopBar(
      {required this.page,
      required this.total,
      required this.accent,
      required this.onSkip});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 12, 0),
        child: Row(children: [
          Text('مكتبة',
              style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: accent.withOpacity(0.65))),
          const Spacer(),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
                color: accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: accent.withOpacity(0.2), width: 0.5)),
            child: Text('${page + 1} / $total',
                style: TextStyle(
                    fontSize: 12, color: accent, fontWeight: FontWeight.w500)),
          ),
          const SizedBox(width: 6),
          TextButton(
              onPressed: onSkip,
              style: TextButton.styleFrom(
                  foregroundColor: AppColors.muted,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              child: const Text('Skip', style: TextStyle(fontSize: 13))),
        ]),
      );
}

// ══════════════════════════════════════════════════════════════════════════
// SLIDE BODY
// ══════════════════════════════════════════════════════════════════════════
class _SlideBody extends StatelessWidget {
  final _SlideData slide;
  final int index;
  final AnimationController seq;
  final Animation<double> shimAnim, breathAnim;
  final Animation<double> arabicOpacity,
      illOpacity,
      illScale,
      titleOpacity,
      chip1,
      chip2,
      chip3;
  final Animation<Offset> arabicSlide, titleSlide;

  const _SlideBody({
    required this.slide,
    required this.index,
    required this.seq,
    required this.shimAnim,
    required this.breathAnim,
    required this.arabicOpacity,
    required this.arabicSlide,
    required this.illOpacity,
    required this.illScale,
    required this.titleOpacity,
    required this.titleSlide,
    required this.chip1,
    required this.chip2,
    required this.chip3,
  });

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(children: [
          const SizedBox(height: 6),

          // Arabic word with shimmer
          AnimatedBuilder(
            animation: seq,
            builder: (_, __) => FadeTransition(
                opacity: arabicOpacity,
                child: SlideTransition(
                  position: arabicSlide,
                  child: _ShimmerWord(
                      word: slide.arabicWord,
                      meaning: slide.arabicMeaning,
                      accent: slide.accent,
                      shimmer: shimAnim),
                )),
          ),
          const SizedBox(height: 18),

          // Illustration
          AnimatedBuilder(
            animation: seq,
            builder: (_, __) => FadeTransition(
                opacity: illOpacity,
                child: ScaleTransition(
                  scale: illScale,
                  child: _Illustration(
                      index: index, accent: slide.accent, breathe: breathAnim),
                )),
          ),
          const SizedBox(height: 22),

          // Title + subtitle
          AnimatedBuilder(
            animation: seq,
            builder: (_, __) => FadeTransition(
                opacity: titleOpacity,
                child: SlideTransition(
                  position: titleSlide,
                  child: Column(children: [
                    Text(slide.title,
                        style: const TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                            height: 1.25),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(slide.subtitle,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.muted, height: 1.7),
                        textAlign: TextAlign.center),
                  ]),
                )),
          ),
          const SizedBox(height: 18),

          // Feature chips (staggered)
          AnimatedBuilder(
              animation: seq,
              builder: (_, __) => Column(children: [
                    FadeTransition(
                        opacity: chip1,
                        child: _Chip(
                            feat: slide.features[0], accent: slide.accent)),
                    const SizedBox(height: 8),
                    FadeTransition(
                        opacity: chip2,
                        child: _Chip(
                            feat: slide.features[1], accent: slide.accent)),
                    const SizedBox(height: 8),
                    FadeTransition(
                        opacity: chip3,
                        child: _Chip(
                            feat: slide.features[2], accent: slide.accent)),
                  ])),
          const SizedBox(height: 12),
        ]),
      );
}

// ══════════════════════════════════════════════════════════════════════════
// SHIMMER ARABIC WORD
// ══════════════════════════════════════════════════════════════════════════
class _ShimmerWord extends StatelessWidget {
  final String word, meaning;
  final Color accent;
  final Animation<double> shimmer;
  const _ShimmerWord(
      {required this.word,
      required this.meaning,
      required this.accent,
      required this.shimmer});

  @override
  Widget build(BuildContext context) => Column(children: [
        AnimatedBuilder(
          animation: shimmer,
          builder: (_, child) => ShaderMask(
            shaderCallback: (bounds) {
              final s = shimmer.value;
              return LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  accent,
                  accent.withOpacity(0.55),
                  Colors.white,
                  accent.withOpacity(0.55),
                  accent,
                ],
                stops: [
                  0.0,
                  (s - 0.2).clamp(0.0, 1.0),
                  s.clamp(0.0, 1.0),
                  (s + 0.2).clamp(0.0, 1.0),
                  1.0
                ],
              ).createShader(bounds);
            },
            child: child!,
          ),
          child: Text(word,
              style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 58,
                  fontWeight: FontWeight.w700,
                  color: accent,
                  height: 1.15),
              textDirection: TextDirection.rtl),
        ),
        Text(meaning,
            style: TextStyle(
                fontSize: 11,
                color: accent.withOpacity(0.55),
                letterSpacing: 3.5,
                fontWeight: FontWeight.w400)),
      ]);
}

// ══════════════════════════════════════════════════════════════════════════
// ILLUSTRATIONS
// ══════════════════════════════════════════════════════════════════════════
class _Illustration extends StatelessWidget {
  final int index;
  final Color accent;
  final Animation<double> breathe;
  const _Illustration(
      {required this.index, required this.accent, required this.breathe});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: breathe,
        builder: (_, child) =>
            Transform.scale(scale: breathe.value, child: child),
        child: SizedBox(
            height: 188,
            child: switch (index) {
              0 => _BookshelfScene(accent: accent),
              1 => _KnowledgeScene(accent: accent),
              2 => _PrayerClockScene(accent: accent),
              _ => const SizedBox(),
            }),
      );
}

// ── Illustration 1: Bookshelf ─────────────────────────────────
class _BookshelfScene extends StatelessWidget {
  final Color accent;
  const _BookshelfScene({required this.accent});

  static const _books = [
    (color: Color(0xFFB8862A), w: 28, h: 145, label: 'صحيح'),
    (color: Color(0xFF4A6741), w: 22, h: 122, label: 'تفسير'),
    (color: Color(0xFF3B3375), w: 34, h: 158, label: 'فقه'),
    (color: Color(0xFF6B2020), w: 24, h: 132, label: 'سيرة'),
    (color: Color(0xFF1A4A5A), w: 28, h: 148, label: 'حديث'),
    (color: Color(0xFF5A3A1A), w: 20, h: 112, label: 'عقيدة'),
  ];

  @override
  Widget build(BuildContext context) => Stack(
        alignment: Alignment.center,
        children: [
          // Back shadow
          Positioned(
              bottom: 10,
              child: Container(
                  width: 250,
                  height: 5,
                  decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(50)))),
          // Shelf plank
          Positioned(
              bottom: 15,
              child: Container(
                  width: 260,
                  height: 9,
                  decoration: BoxDecoration(
                      color: accent.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(5),
                      boxShadow: [
                        BoxShadow(
                            color: accent.withOpacity(0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 4))
                      ]))),
          // Books
          Positioned(
              bottom: 24,
              child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: _books
                      .map((b) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: b.w.toDouble(),
                            height: b.h.toDouble(),
                            decoration: BoxDecoration(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4)),
                                gradient: LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      b.color,
                                      b.color.withOpacity(0.72)
                                    ]),
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.black.withOpacity(0.14),
                                      blurRadius: 5,
                                      offset: const Offset(2, 2))
                                ]),
                            child: RotatedBox(
                                quarterTurns: 3,
                                child: Center(
                                    child: Text(b.label,
                                        style: const TextStyle(
                                            fontFamily: 'Amiri',
                                            fontSize: 9,
                                            color: Colors.white70,
                                            fontWeight: FontWeight.w700),
                                        textDirection: TextDirection.rtl))),
                          ))
                      .toList())),
          // Label badge
          Positioned(
              top: 4,
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                      color: accent.withOpacity(0.09),
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(
                          color: accent.withOpacity(0.22), width: 0.5)),
                  child: Text('مكتبتي',
                      style: TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 16,
                          color: accent,
                          fontWeight: FontWeight.w700),
                      textDirection: TextDirection.rtl))),
        ],
      );
}

// ── Illustration 2: Knowledge cards ──────────────────────────
class _KnowledgeScene extends StatelessWidget {
  final Color accent;
  const _KnowledgeScene({required this.accent});

  @override
  Widget build(BuildContext context) =>
      Stack(alignment: Alignment.center, children: [
        // Glow
        Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                    colors: [accent.withOpacity(0.09), Colors.transparent]))),
        // Back-left card (Quran)
        Positioned(
            left: 16,
            top: 14,
            child: Transform.rotate(
                angle: -0.06,
                child: _KCard(
                    title: 'القرآن الكريم',
                    sub: '114 Surahs • Offline',
                    icon: Icons.menu_book_rounded,
                    color: AppColors.gold))),
        // Back-right card (Hadith)
        Positioned(
            right: 16,
            top: 24,
            child: Transform.rotate(
                angle: 0.05,
                child: _KCard(
                    title: 'الحديث الشريف',
                    sub: '17,000+ hadiths',
                    icon: Icons.format_list_bulleted,
                    color: AppColors.sage))),
        // Front centre card (Daily)
        Positioned(
            bottom: 0,
            child: _KCard(
                title: 'Daily Verse',
                sub: 'A new ayah every day',
                icon: Icons.wb_sunny_rounded,
                color: accent,
                wide: true)),
      ]);
}

class _KCard extends StatelessWidget {
  final String title, sub;
  final IconData icon;
  final Color color;
  final bool wide;
  const _KCard(
      {required this.title,
      required this.sub,
      required this.icon,
      required this.color,
      this.wide = false});
  @override
  Widget build(BuildContext context) => Container(
        width: wide ? 200 : 130,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.2), width: 0.5),
            boxShadow: [
              BoxShadow(
                  color: color.withOpacity(0.14),
                  blurRadius: 16,
                  offset: const Offset(0, 6))
            ]),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 18)),
          const SizedBox(width: 10),
          Flexible(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                Text(title,
                    style: TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink),
                    textDirection: TextDirection.rtl,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                Text(sub,
                    style:
                        const TextStyle(fontSize: 10, color: AppColors.muted)),
              ])),
        ]),
      );
}

// ── Illustration 3: Prayer clock ──────────────────────────────
class _PrayerClockScene extends StatefulWidget {
  final Color accent;
  const _PrayerClockScene({required this.accent});
  @override
  State<_PrayerClockScene> createState() => _PrayerClockSceneState();
}

class _PrayerClockSceneState extends State<_PrayerClockScene>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _sweep;

  static const _names = ['Fajr', 'Sunrise', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
  static const _times = ['04:45', '06:12', '12:30', '16:00', '18:45', '20:15'];
  static const _colors = [
    Color(0xFF3B5E8C),
    Color(0xFFB8862A),
    Color(0xFFD4A843),
    Color(0xFF5A8C3B),
    Color(0xFF8C3B5A),
    Color(0xFF3B3B8C)
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        duration: const Duration(milliseconds: 1400), vsync: this);
    _sweep = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 280), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _sweep,
        builder: (_, __) => CustomPaint(
          size: const Size(double.infinity, 188),
          painter: _ClockPainter(
              progress: _sweep.value,
              accent: widget.accent,
              names: _names,
              times: _times,
              colors: _colors),
        ),
      );
}

class _ClockPainter extends CustomPainter {
  final double progress;
  final Color accent;
  final List<String> names, times;
  final List<Color> colors;
  _ClockPainter(
      {required this.progress,
      required this.accent,
      required this.names,
      required this.times,
      required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2 + 8);
    const r = 66.0;

    // BG fill
    canvas.drawCircle(c, r, Paint()..color = accent.withOpacity(0.07));
    // BG ring
    canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = accent.withOpacity(0.18)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0);
    // Progress arc
    canvas.drawArc(
        Rect.fromCircle(center: c, radius: r - 4),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..color = accent.withOpacity(0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round);
    // Inner circle
    canvas.drawCircle(c, 22, Paint()..color = accent.withOpacity(0.08));
    canvas.drawCircle(
        c,
        22,
        Paint()
          ..color = accent.withOpacity(0.22)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.5);
    // Centre label
    final tp = TextPainter(
        text: TextSpan(
            text: 'صلاة',
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: accent)),
        textDirection: TextDirection.rtl)
      ..layout();
    tp.paint(canvas, Offset(c.dx - tp.width / 2, c.dy - tp.height / 2));

    // Prayer dots + labels
    final n = names.length;
    for (int i = 0; i < n; i++) {
      final frac = i / (n - 1);
      if (frac > progress) continue;
      final angle = -math.pi / 2 + (2 * math.pi * i) / n;
      final pos = Offset(
          c.dx + (r + 20) * math.cos(angle), c.dy + (r + 20) * math.sin(angle));
      canvas.drawCircle(pos, 5, Paint()..color = colors[i]);

      final nameTp = TextPainter(
          text: TextSpan(
              text: names[i],
              style: TextStyle(
                  fontSize: 8, fontWeight: FontWeight.w600, color: colors[i])),
          textDirection: TextDirection.ltr)
        ..layout();
      final timeTp = TextPainter(
          text: TextSpan(
              text: times[i],
              style: const TextStyle(fontSize: 8, color: AppColors.muted)),
          textDirection: TextDirection.ltr)
        ..layout();

      final lx = math.cos(angle) >= 0 ? 10.0 : -nameTp.width - 10;
      final ly = -nameTp.height - 2;
      nameTp.paint(canvas, pos + Offset(lx, ly));
      timeTp.paint(canvas, pos + Offset(lx, ly + nameTp.height));
    }
  }

  @override
  bool shouldRepaint(_ClockPainter o) => o.progress != progress;
}

// ══════════════════════════════════════════════════════════════════════════
// FEATURE CHIP
// ══════════════════════════════════════════════════════════════════════════
class _Chip extends StatelessWidget {
  final _Feat feat;
  final Color accent;
  const _Chip({required this.feat, required this.accent});

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.78),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accent.withOpacity(0.15), width: 0.5),
            boxShadow: [
              BoxShadow(
                  color: accent.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2))
            ]),
        child: Row(children: [
          Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                  color: accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(feat.icon, size: 16, color: accent)),
          const SizedBox(width: 12),
          Expanded(
              child: Text(feat.label,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.ink, height: 1.3))),
          Icon(Icons.check_rounded, size: 13, color: accent.withOpacity(0.45)),
        ]),
      );
}

// ══════════════════════════════════════════════════════════════════════════
// BOTTOM BAR
// ══════════════════════════════════════════════════════════════════════════
class _BottomBar extends StatelessWidget {
  final int page, total;
  final Color accent;
  final VoidCallback onNext;
  const _BottomBar(
      {required this.page,
      required this.total,
      required this.accent,
      required this.onNext});

  @override
  Widget build(BuildContext context) {
    final isLast = page == total - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 4, 28, 30),
      child: Column(children: [
        // Pill dots
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
                total,
                (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: page == i ? 24 : 7,
                    height: 7,
                    decoration: BoxDecoration(
                        color: page == i ? accent : accent.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(4))))),
        const SizedBox(height: 18),

        // CTA button
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                    color: accent.withOpacity(0.38),
                    blurRadius: 18,
                    offset: const Offset(0, 7))
              ]),
          child: Material(
              color: Colors.transparent,
              child: InkWell(
                  onTap: onNext,
                  borderRadius: BorderRadius.circular(50),
                  child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(isLast ? 'Get started' : 'Continue',
                                style: const TextStyle(
                                    fontFamily: 'Amiri',
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white)),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward_rounded,
                                color: Colors.white, size: 18),
                          ])))),
        ),
        const SizedBox(height: 10),

        // Swipe hint
        if (!isLast)
          Text('Swipe to explore',
              style: TextStyle(
                  fontSize: 11,
                  color: AppColors.muted.withOpacity(0.55),
                  letterSpacing: 0.5)),
      ]),
    );
  }
}
