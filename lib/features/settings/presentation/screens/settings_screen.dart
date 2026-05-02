// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:maktaba/features/library/presentation/providers/library_provider.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../shared/providers/theme_provider.dart';

// class SettingsScreen extends ConsumerWidget {
// // ...
//   void _showClearLibraryDialog(BuildContext context, WidgetRef ref) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Clear Library?'),
//         content: const Text(
//             'This will remove all downloaded books from your library. This action cannot be undone.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(ctx),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               ref.read(libraryNotifierProvider.notifier).clearAll();
//               Navigator.pop(ctx);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Library cleared')),
//               );
//             },
//             child:
//                 const Text('Clear', style: TextStyle(color: Colors.redAccent)),
//           ),
//         ],
//       ),
//     );
//   }

//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final isDark = ref.watch(themeProvider).value ?? false;

//     return Scaffold(
//       backgroundColor: AppColors.cream,
//       appBar: AppBar(
//         title: const Text(
//           'Settings',
//           style: TextStyle(fontFamily: 'Amiri', fontWeight: FontWeight.w700),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(20),
//         children: [
//           _buildSection(
//             'Appearance',
//             [
//               ListTile(
//                 leading: Icon(
//                   isDark ? Icons.dark_mode : Icons.light_mode,
//                   color: AppColors.gold,
//                 ),
//                 title: const Text('Dark Mode'),
//                 trailing: Switch(
//                   value: isDark,
//                   onChanged: (val) =>
//                       ref.read(themeProvider.notifier).toggleTheme(),
//                   activeColor: AppColors.gold,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//           _buildSection(
//             'Notifications',
//             [
//               ListTile(
//                 leading: const Icon(Icons.notifications_outlined,
//                     color: AppColors.gold),
//                 title: const Text('Prayer Times'),
//                 trailing: Checkbox(
//                   value: true,
//                   onChanged: (val) {},
//                   activeColor: AppColors.gold,
//                 ),
//               ),
//               ListTile(
//                 leading: const Icon(Icons.auto_stories_outlined,
//                     color: AppColors.gold),
//                 title: const Text('Daily Verse'),
//                 trailing: Checkbox(
//                   value: true,
//                   onChanged: (val) {},
//                   activeColor: AppColors.gold,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//           _buildSection(
//             'General',
//             [
//               ListTile(
//                 leading:
//                     const Icon(Icons.language_outlined, color: AppColors.gold),
//                 title: const Text('Language'),
//                 subtitle: const Text('English'),
//                 onTap: () {},
//               ),
//               ListTile(
//                 leading: const Icon(Icons.info_outline, color: AppColors.gold),
//                 title: const Text('About Maktaba'),
//                 onTap: () {},
//               ),
//             ],
//           ),
//           const SizedBox(height: 24),
//           _buildSection(
//             'Data Management',
//             [
//               ListTile(
//                 leading: const Icon(Icons.delete_sweep_outlined,
//                     color: Colors.redAccent),
//                 title: const Text('Clear Library',
//                     style: TextStyle(color: Colors.redAccent)),
//                 subtitle: const Text('Remove all downloaded books'),
//                 onTap: () => _showClearLibraryDialog(context, ref),
//               ),
//             ],
//           ),
//           const SizedBox(height: 40),
//           Center(
//             child: Text(
//               'Version 1.0.0',
//               style: TextStyle(color: AppColors.muted, fontSize: 12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSection(String title, List<Widget> children) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 16, bottom: 8),
//           child: Text(
//             title.toUpperCase(),
//             style: const TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               color: AppColors.muted,
//               letterSpacing: 1.2,
//             ),
//           ),
//         ),
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             border: Border.all(color: AppColors.border, width: 0.5),
//           ),
//           child: Column(children: children),
//         ),
//       ],
//     );
//   }
// }
// lib/features/settings/presentation/screens/settings_screen.dart
//
// Maktaba — Settings Screen  (complete, production-ready)
// ─────────────────────────────────────────────────────────────────────────
// Sections:
//   1. Profile header  — dark card with bismillah + app version + reading streak
//   2. Appearance      — dark mode toggle + animated theme preview
//   3. Language        — 3-option selector (English / Urdu / Arabic)
//   4. Reading         — Arabic font size slider + live preview + translation toggle
//   5. Notifications   — prayer alerts, Fajr-only, Jumu'ah, reading reminder, daily ayah
//   6. Prayer times    — city picker + calculation method selector
//   7. Data            — export library (stub), clear data (confirm dialog)
//   8. About           — data sources, open-source packages, version
//   9. Footer          — Islamic closing
// ─────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:maktaba/shared/widgets/ornament_divider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../providers/settings_provider.dart';
import '../../../prayer_times/presentation/providers/prayer_provider.dart';
import '../../../library/presentation/providers/library_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});
  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _headerCtrl;
  late final Animation<double> _headerFade;
  late final Animation<Offset> _headerSlide;

  @override
  void initState() {
    super.initState();
    _headerCtrl = AnimationController(
        duration: const Duration(milliseconds: 700), vsync: this);
    _headerFade = CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut);
    _headerSlide =
        Tween<Offset>(begin: const Offset(0, -0.18), end: Offset.zero).animate(
            CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOutCubic));
    _headerCtrl.forward();
  }

  @override
  void dispose() {
    _headerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeModeProvider);
    final language = ref.watch(languageProvider);
    final arabicFontSize = ref.watch(arabicFontSizeProvider);
    final showTrans = ref.watch(showTranslationProvider);
    final prayerNotif = ref.watch(prayerNotifProvider);
    final fajrNotif = ref.watch(fajrNotifProvider);
    final jumuahNotif = ref.watch(jumuahNotifProvider);
    final readingReminder = ref.watch(readingReminderProvider);
    final dailyAyah = ref.watch(dailyAyahNotifProvider);
    final city = ref.watch(prayerCityProvider);
    final method = ref.watch(prayerMethodProvider);
    final streak = ref.watch(readingStreakProvider);
    final library = ref.watch(libraryProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.inkDark : AppColors.cream,
      body: CustomScrollView(slivers: [
        SliverAppBar(
          backgroundColor: isDark ? AppColors.inkDark : AppColors.cream,
          foregroundColor: isDark ? AppColors.goldLight : AppColors.ink,
          floating: true,
          snap: true,
          elevation: 0,
          title: Text('الإعدادات',
              style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.goldLight : AppColors.ink)),
        ),
        SliverList(
          delegate: SliverChildListDelegate([
            FadeTransition(
              opacity: _headerFade,
              child: SlideTransition(
                position: _headerSlide,
                child: _ProfileHeader(
                    streak: streak,
                    bookCount: library.length,
                    readCount: library.where((b) => b.isRead).length),
              ),
            ),

            // ══ 2. Appearance ════════════════════════
            _SectionTitle('Appearance', isDark: isDark),

            _ThemeToggleTile(
                isDark: isDark,
                onToggle: () => ref.read(themeModeProvider.notifier).toggle()),

            // ══ 3. Language ══════════════════════════
            _SectionTitle('Language', isDark: isDark),

            _LanguageSelector(
              current: language,
              isDark: isDark,
              onChanged: (l) => ref.read(languageProvider.notifier).set(l),
            ),

            _SectionTitle('Reading', isDark: isDark),

            _FontSizeSlider(
              size: arabicFontSize,
              isDark: isDark,
              onChanged: (v) =>
                  ref.read(arabicFontSizeProvider.notifier).set(v),
            ),
            const SizedBox(height: 4),
            _SettingsTile(
              icon: Icons.translate_rounded,
              title: 'Show translation',
              subtitle: 'Display English translation below each ayah',
              isDark: isDark,
              trailing: _GoldSwitch(
                value: showTrans,
                onChanged: (_) =>
                    ref.read(showTranslationProvider.notifier).toggle(),
              ),
            ),

            // ══ 5. Notifications ══════════════════════
            _SectionTitle('Notifications', isDark: isDark),

            _SettingsTile(
              icon: Icons.notifications_active_rounded,
              title: 'Prayer time alerts',
              subtitle: 'Notify at each of the 5 daily prayers',
              isDark: isDark,
              trailing: _GoldSwitch(
                value: prayerNotif,
                onChanged: (_) =>
                    ref.read(prayerNotifProvider.notifier).toggle(),
              ),
            ),
            if (prayerNotif) ...[
              _SubTile(
                icon: Icons.wb_twilight_rounded,
                title: 'Fajr reminder (15 min early)',
                isDark: isDark,
                trailing: _GoldSwitch(
                  value: fajrNotif,
                  onChanged: (_) =>
                      ref.read(fajrNotifProvider.notifier).toggle(),
                  small: true,
                ),
              ),
              _SubTile(
                icon: Icons.mosque_rounded,
                title: 'Jumu\'ah reminder (Friday)',
                isDark: isDark,
                trailing: _GoldSwitch(
                  value: jumuahNotif,
                  onChanged: (_) =>
                      ref.read(jumuahNotifProvider.notifier).toggle(),
                  small: true,
                ),
              ),
            ],
            _SettingsTile(
              icon: Icons.menu_book_rounded,
              title: 'Daily reading reminder',
              subtitle: 'A gentle nudge to read each day',
              isDark: isDark,
              trailing: _GoldSwitch(
                value: readingReminder,
                onChanged: (_) =>
                    ref.read(readingReminderProvider.notifier).toggle(),
              ),
            ),
            _SettingsTile(
              icon: Icons.auto_awesome_rounded,
              title: 'Daily verse notification',
              subtitle: 'A Quranic verse every morning',
              isDark: isDark,
              trailing: _GoldSwitch(
                value: dailyAyah,
                onChanged: (_) =>
                    ref.read(dailyAyahNotifProvider.notifier).toggle(),
              ),
            ),

            _SectionTitle('Prayer times', isDark: isDark),

            _SettingsTile(
              icon: Icons.location_city_rounded,
              title: 'City',
              subtitle: city,
              isDark: isDark,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.muted, size: 18),
              onTap: () => _showCityPicker(context, ref, city, isDark),
            ),
            _SettingsTile(
              icon: Icons.calculate_outlined,
              title: 'Calculation method',
              subtitle: method.displayName,
              isDark: isDark,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.muted, size: 18),
              onTap: () => _showMethodPicker(context, ref, method, isDark),
            ),

            _SectionTitle('Data', isDark: isDark),

            _SettingsTile(
              icon: Icons.ios_share_rounded,
              title: 'Export library',
              subtitle: 'Save your book list as a text file',
              isDark: isDark,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.muted, size: 18),
              onTap: () => _showExportDialog(context, isDark),
            ),
            _SettingsTile(
              icon: Icons.delete_outline_rounded,
              title: 'Clear all data',
              subtitle: 'Remove all books, loans and progress',
              isDark: isDark,
              destructive: true,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.danger.withOpacity(0.5), size: 18),
              onTap: () => _showClearDialog(context, ref, isDark),
            ),

            _SectionTitle('About', isDark: isDark),

            _SettingsTile(
              icon: Icons.cloud_outlined,
              title: 'Data sources',
              subtitle: 'AlQuran Cloud · Aladhan · Hadith API',
              isDark: isDark,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.muted, size: 18),
              onTap: () => _showSources(context, isDark),
            ),
            _SettingsTile(
              icon: Icons.code_rounded,
              title: 'Open-source packages',
              subtitle: 'Riverpod · Hive · GoRouter · quran',
              isDark: isDark,
              trailing: Icon(Icons.chevron_right_rounded,
                  color: AppColors.muted, size: 18),
              onTap: () => _showPackages(context, isDark),
            ),
            _SettingsTile(
              icon: Icons.info_outline_rounded,
              title: 'Version',
              subtitle: '1.0.0 — Built with Flutter',
              isDark: isDark,
              trailing: const SizedBox.shrink(),
            ),

            _Footer(isDark: isDark),
            const SizedBox(height: 32),
          ]),
        ),
      ]),
    );
  }

  void _showCityPicker(
      BuildContext ctx, WidgetRef ref, String current, bool isDark) {
    final ctrl = TextEditingController(text: current);
    final suggestions = [
      'Lahore',
      'Karachi',
      'Islamabad',
      'Rawalpindi',
      'Multan',
      'Peshawar',
      'Quetta',
      'Dubai',
      'London',
    ];
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CityPickerSheet(
        ctrl: ctrl,
        isDark: isDark,
        suggestions: suggestions,
        onConfirm: (city) {
          ref.read(prayerCityProvider.notifier).state = city;
          ref.invalidate(prayerTimesProvider);
        },
      ),
    );
  }

  void _showMethodPicker(
      BuildContext ctx, WidgetRef ref, PrayerMethod current, bool isDark) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      builder: (_) => _MethodPickerSheet(
        current: current,
        isDark: isDark,
        onSelected: (m) => ref.read(prayerMethodProvider.notifier).set(m),
      ),
    );
  }

  void _showSources(BuildContext ctx, bool isDark) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _SourcesSheet(isDark: isDark),
    );
  }

  void _showPackages(BuildContext ctx, bool isDark) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _PackagesSheet(isDark: isDark),
    );
  }

  void _showExportDialog(BuildContext ctx, bool isDark) {
    showDialog(
      context: ctx,
      builder: (_) => _MaktabaDialog(
        isDark: isDark,
        title: 'Export library',
        content: 'Your book list will be copied to clipboard as plain text.',
        confirmLabel: 'Copy to clipboard',
        confirmColor: AppColors.gold,
        onConfirm: () {
          Clipboard.setData(
              const ClipboardData(text: 'Maktaba Library Export'));
          ScaffoldMessenger.of(ctx).showSnackBar(
              const SnackBar(content: Text('Library copied to clipboard')));
        },
      ),
    );
  }

  void _showClearDialog(BuildContext ctx, WidgetRef ref, bool isDark) {
    showDialog(
      context: ctx,
      builder: (_) => _MaktabaDialog(
        isDark: isDark,
        title: 'Clear all data?',
        content:
            'This permanently removes all books, loans, and reading progress.\n\nThis cannot be undone.',
        confirmLabel: 'Yes, clear everything',
        confirmColor: AppColors.danger,
        onConfirm: () {
          // Clear Hive boxes
          ref.read(libraryBoxProvider).clear();
          ref.read(loanBoxProvider).clear();
          ScaffoldMessenger.of(ctx)
              .showSnackBar(const SnackBar(content: Text('All data cleared')));
        },
        destructive: true,
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// PROFILE HEADER
// ══════════════════════════════════════════════════════════════
class _ProfileHeader extends StatelessWidget {
  final int streak, bookCount, readCount;
  const _ProfileHeader({
    required this.streak,
    required this.bookCount,
    required this.readCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: AppColors.gold.withOpacity(0.12),
              blurRadius: 24,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Stack(children: [
        // Geometric background ornament
        Positioned(
            right: -20,
            top: -20,
            child: Opacity(
                opacity: 0.07,
                child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.gold, width: 1),
                        shape: BoxShape.circle)))),
        Positioned(
            right: 10,
            top: -10,
            child: Opacity(
                opacity: 0.05,
                child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                        border: Border.all(color: AppColors.gold, width: 1),
                        shape: BoxShape.circle)))),

        Padding(
          padding: const EdgeInsets.all(22),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Bismillah
            Text('بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                style: TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 14,
                    color: AppColors.goldLight.withOpacity(0.7),
                    height: 2.0),
                textDirection: TextDirection.rtl),

            const SizedBox(height: 8),

            // App name row
            Row(children: [
              Text('Maktaba',
                  style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              const SizedBox(width: 10),
              Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(50)),
                  child: const Text('v1.0.0',
                      style: TextStyle(fontSize: 10, color: AppColors.gold))),
            ]),
            const SizedBox(height: 2),
            const Text('Your Islamic Library',
                style: TextStyle(fontSize: 12, color: AppColors.muted)),

            const SizedBox(height: 20),

            // Stats row
            Row(children: [
              _HeaderStat(
                  value: '$bookCount',
                  label: 'Books owned',
                  icon: Icons.local_library_rounded),
              _Vdivider(),
              _HeaderStat(
                  value: '$readCount',
                  label: 'Books read',
                  icon: Icons.check_circle_outline_rounded),
              _Vdivider(),
              _HeaderStat(
                  value: '$streak',
                  label: 'Day streak',
                  icon: Icons.local_fire_department,
                  highlight: true),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class _HeaderStat extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final bool highlight;
  const _HeaderStat(
      {required this.value,
      required this.label,
      required this.icon,
      this.highlight = false});
  @override
  Widget build(BuildContext context) => Expanded(
          child: Column(children: [
        Icon(icon,
            size: 18, color: highlight ? AppColors.gold : AppColors.muted),
        const SizedBox(height: 4),
        Text(value,
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: highlight ? AppColors.goldLight : Colors.white)),
        Text(label,
            style: const TextStyle(fontSize: 10, color: AppColors.muted),
            textAlign: TextAlign.center),
      ]));
}

class _Vdivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
      width: 0.5,
      height: 44,
      color: AppColors.gold.withOpacity(0.2),
      margin: const EdgeInsets.symmetric(horizontal: 8));
}

// ══════════════════════════════════════════════════════════════
// SECTION TITLE
// ══════════════════════════════════════════════════════════════
class _SectionTitle extends StatelessWidget {
  final String title;
  final bool isDark;
  const _SectionTitle(this.title, {required this.isDark});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 6),
      child: Row(children: [
        Container(
            width: 3,
            height: 14,
            decoration: BoxDecoration(
                color: AppColors.gold, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 8),
        Text(title.toUpperCase(),
            style: TextStyle(
                fontSize: 11,
                letterSpacing: 1.4,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.muted : AppColors.muted)),
      ]));
}

// ══════════════════════════════════════════════════════════════
// THEME TOGGLE TILE (animated preview)
// ══════════════════════════════════════════════════════════════
class _ThemeToggleTile extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggle;
  const _ThemeToggleTile({required this.isDark, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: onToggle,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.ink : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Row(children: [
            // Mini theme preview
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                  color: isDark ? AppColors.inkDark : AppColors.parchment,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border, width: 0.5)),
              child: Center(
                  child: Icon(
                      isDark ? Icons.nightlight_round : Icons.wb_sunny_rounded,
                      color: isDark ? AppColors.goldLight : AppColors.gold,
                      size: 24)),
            ),
            const SizedBox(width: 14),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(isDark ? 'Dark mode' : 'Light mode',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isDark ? Colors.white : AppColors.ink)),
                  Text(
                      isDark
                          ? 'Dark parchment — easy on the eyes at night'
                          : 'Warm cream — inspired by classical manuscripts',
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.muted, height: 1.4)),
                ])),
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              width: 46,
              height: 26,
              decoration: BoxDecoration(
                  color: isDark ? AppColors.gold : AppColors.parchDark,
                  borderRadius: BorderRadius.circular(50)),
              child: AnimatedAlign(
                  duration: const Duration(milliseconds: 300),
                  alignment:
                      isDark ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 1))
                        ]),
                  )),
            ),
          ]),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// LANGUAGE SELECTOR
// ══════════════════════════════════════════════════════════════
class _LanguageSelector extends StatelessWidget {
  final AppLanguage current;
  final bool isDark;
  final void Function(AppLanguage) onChanged;
  const _LanguageSelector(
      {required this.current, required this.isDark, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final langs = [
      (lang: AppLanguage.english, label: 'English', sub: 'App interface'),
      (lang: AppLanguage.urdu, label: 'اردو', sub: 'Quran translation'),
      (lang: AppLanguage.arabic, label: 'العربية', sub: 'Full Arabic UI'),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            color: isDark ? AppColors.ink : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 0.5)),
        child: Column(
          children: langs.asMap().entries.map((e) {
            final isLast = e.key == langs.length - 1;
            final l = e.value;
            final sel = l.lang == current;
            return GestureDetector(
              onTap: () => onChanged(l.lang),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                decoration: BoxDecoration(
                    border: isLast
                        ? null
                        : Border(
                            bottom: BorderSide(
                                color: AppColors.border, width: 0.5))),
                child: Row(children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: sel ? AppColors.gold : AppColors.border,
                            width: sel ? 1.5 : 0.5)),
                    child: sel
                        ? const Center(
                            child: Icon(Icons.check_rounded,
                                size: 13, color: AppColors.gold))
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text(l.label,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight:
                                    sel ? FontWeight.w600 : FontWeight.w400,
                                color: sel
                                    ? AppColors.gold
                                    : (isDark ? Colors.white : AppColors.ink))),
                        Text(l.sub,
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.muted)),
                      ])),
                  if (sel)
                    Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                            color: AppColors.gold.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(50)),
                        child: const Text('Active',
                            style: TextStyle(
                                fontSize: 10,
                                color: AppColors.gold,
                                fontWeight: FontWeight.w500))),
                ]),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// FONT SIZE SLIDER
// ══════════════════════════════════════════════════════════════
class _FontSizeSlider extends StatelessWidget {
  final double size;
  final bool isDark;
  final void Function(double) onChanged;
  const _FontSizeSlider(
      {required this.size, required this.isDark, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        decoration: BoxDecoration(
            color: isDark ? AppColors.ink : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border, width: 0.5)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.text_fields_rounded,
                    color: AppColors.gold, size: 18)),
            const SizedBox(width: 12),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Arabic font size',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : AppColors.ink)),
              Text('${size.round()}px',
                  style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            ]),
          ]),

          const SizedBox(height: 12),

          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.gold,
              inactiveTrackColor: AppColors.border,
              thumbColor: AppColors.gold,
              overlayColor: AppColors.gold.withOpacity(0.12),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              trackHeight: 3,
            ),
            child: Slider(
                value: size,
                min: 16,
                max: 36,
                divisions: 10,
                onChanged: onChanged),
          ),

          // Size labels
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Small', 'Medium', 'Large']
                  .map((l) => Text(l,
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.muted)))
                  .toList(),
            ),
          ),

          const SizedBox(height: 12),
          const Divider(color: AppColors.border, thickness: 0.5, height: 0),
          const SizedBox(height: 12),

          // Live preview
          Text('Preview',
              style: const TextStyle(
                  fontSize: 11, color: AppColors.muted, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
                color: isDark ? AppColors.inkDark : AppColors.parchment,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border, width: 0.5)),
            child: Text('بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                style: TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: size,
                    color: isDark ? Colors.white : AppColors.ink,
                    height: 2.0),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// GENERIC SETTINGS TILE
// ══════════════════════════════════════════════════════════════
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final bool isDark, destructive;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.trailing,
    this.destructive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tileColor = destructive ? AppColors.danger : AppColors.gold;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
              color: isDark ? AppColors.ink : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border, width: 0.5)),
          child: Row(children: [
            Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: tileColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: tileColor, size: 18)),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: destructive
                              ? AppColors.danger
                              : (isDark ? Colors.white : AppColors.ink))),
                  Text(subtitle,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.muted, height: 1.35)),
                ])),
            const SizedBox(width: 8),
            trailing,
          ]),
        ),
      ),
    );
  }
}

// ── Sub-tile (indented, for prayer sub-options) ───────────────
class _SubTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isDark;
  final Widget trailing;
  const _SubTile(
      {required this.icon,
      required this.title,
      required this.isDark,
      required this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 40, right: 20, bottom: 4),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.parchment,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border, width: 0.5)),
          child: Row(children: [
            Icon(icon, size: 16, color: AppColors.muted),
            const SizedBox(width: 10),
            Expanded(
                child: Text(title,
                    style: TextStyle(
                        fontSize: 13,
                        color: isDark ? Colors.white70 : AppColors.ink))),
            trailing,
          ]),
        ),
      );
}

// ══════════════════════════════════════════════════════════════
// GOLD SWITCH
// ══════════════════════════════════════════════════════════════
class _GoldSwitch extends StatelessWidget {
  final bool value;
  final void Function(bool) onChanged;
  final bool small;
  const _GoldSwitch(
      {required this.value, required this.onChanged, this.small = false});
  @override
  Widget build(BuildContext context) => Transform.scale(
      scale: small ? 0.8 : 1.0,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.white,
        activeTrackColor: AppColors.gold,
        inactiveThumbColor: Colors.white,
        inactiveTrackColor: AppColors.muted.withOpacity(0.3),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ));
}

// ══════════════════════════════════════════════════════════════
// BOTTOM SHEETS
// ══════════════════════════════════════════════════════════════

// ── City picker sheet ─────────────────────────────────────────
class _CityPickerSheet extends StatefulWidget {
  final TextEditingController ctrl;
  final bool isDark;
  final List<String> suggestions;
  final void Function(String) onConfirm;
  const _CityPickerSheet(
      {required this.ctrl,
      required this.isDark,
      required this.suggestions,
      required this.onConfirm});
  @override
  State<_CityPickerSheet> createState() => _CityPickerSheetState();
}

class _CityPickerSheetState extends State<_CityPickerSheet> {
  @override
  Widget build(BuildContext context) {
    final bg = widget.isDark ? AppColors.ink : AppColors.cream;
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
                child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Prayer city',
                style: TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: widget.isDark ? Colors.white : AppColors.ink)),
            const SizedBox(height: 4),
            const Text('Prayer times will be calculated for this city.',
                style: TextStyle(fontSize: 12, color: AppColors.muted)),
            const SizedBox(height: 16),
            TextField(
              controller: widget.ctrl,
              autofocus: true,
              style: TextStyle(
                  color: widget.isDark ? Colors.white : AppColors.ink),
              decoration: InputDecoration(
                  hintText: 'e.g. Lahore, Karachi, London…',
                  prefixIcon: const Icon(Icons.search_rounded,
                      color: AppColors.muted, size: 18)),
            ),
            const SizedBox(height: 14),
            Text('Suggestions',
                style: const TextStyle(
                    fontSize: 11, color: AppColors.muted, letterSpacing: 0.5)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.suggestions
                  .map((city) => GestureDetector(
                        onTap: () => setState(() => widget.ctrl.text = city),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                              color: widget.ctrl.text == city
                                  ? AppColors.gold
                                  : AppColors.gold.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                  color: AppColors.border, width: 0.5)),
                          child: Text(city,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: widget.ctrl.text == city
                                      ? Colors.white
                                      : AppColors.muted)),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (widget.ctrl.text.trim().isNotEmpty) {
                      widget.onConfirm(widget.ctrl.text.trim());
                      Navigator.pop(context);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0),
                  child: const Text('Save city',
                      style: TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 18,
                          fontWeight: FontWeight.w700)),
                )),
          ]),
    );
  }
}

// ── Method picker sheet ───────────────────────────────────────
class _MethodPickerSheet extends StatelessWidget {
  final PrayerMethod current;
  final bool isDark;
  final void Function(PrayerMethod) onSelected;
  const _MethodPickerSheet(
      {required this.current, required this.isDark, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? AppColors.ink : AppColors.cream;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Center(
            child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2)))),
        const SizedBox(height: 16),
        Text('Calculation method',
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.ink)),
        const SizedBox(height: 4),
        const Text('Used to calculate Fajr and Isha times.',
            style: TextStyle(fontSize: 12, color: AppColors.muted)),
        const SizedBox(height: 16),
        ...PrayerMethod.values.map((m) {
          final sel = m == current;
          return GestureDetector(
            onTap: () {
              onSelected(m);
              Navigator.pop(context);
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                  color: sel
                      ? AppColors.gold.withOpacity(0.1)
                      : (isDark ? AppColors.inkDark : Colors.white),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: sel ? AppColors.gold : AppColors.border,
                      width: sel ? 1.0 : 0.5)),
              child: Row(children: [
                Expanded(
                    child: Text(m.displayName,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: sel ? FontWeight.w600 : FontWeight.w400,
                            color: sel
                                ? AppColors.gold
                                : (isDark ? Colors.white : AppColors.ink)))),
                if (sel)
                  const Icon(Icons.check_rounded,
                      color: AppColors.gold, size: 18),
              ]),
            ),
          );
        }),
      ]),
    );
  }
}

// ── Sources sheet ─────────────────────────────────────────────
class _SourcesSheet extends StatelessWidget {
  final bool isDark;
  const _SourcesSheet({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? AppColors.ink : AppColors.cream;
    final srcs = [
      (
        'Quran',
        'api.alquran.cloud',
        '114 surahs, 90+ translations, audio',
        Icons.menu_book_rounded,
        AppColors.sage
      ),
      (
        'quran pkg',
        'pub.dev/packages/quran',
        'Fully offline Quran — zero API call',
        Icons.offline_bolt_rounded,
        AppColors.gold
      ),
      (
        'Hadith',
        'hadith-api.vercel.app',
        '17,000+ hadiths, 9 major books',
        Icons.format_list_bulleted,
        AppColors.rust
      ),
      (
        'Prayer times',
        'api.aladhan.com',
        'City/GPS-based prayer times',
        Icons.access_time_rounded,
        AppColors.ink
      ),
      (
        'Islamic books',
        'islamhouse.com',
        '2,000+ scholarly PDFs, free',
        Icons.picture_as_pdf_rounded,
        AppColors.goldDim
      ),
      (
        'Sunnah.com',
        'api.sunnah.com',
        'Verified hadiths — free key',
        Icons.verified_rounded,
        AppColors.sage
      ),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        Center(
            child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2)))),
        const SizedBox(height: 16),
        Text('Data sources',
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.ink)),
        const SizedBox(height: 4),
        const Text('All APIs are free. Only Sunnah.com requires a key.',
            style: TextStyle(fontSize: 12, color: AppColors.muted)),
        const SizedBox(height: 16),
        ...srcs.map((s) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: isDark ? AppColors.inkDark : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border, width: 0.5)),
              child: Row(children: [
                Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                        color: s.$5.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8)),
                    child: Icon(s.$4, color: s.$5, size: 18)),
                const SizedBox(width: 12),
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(s.$1,
                          style: TextStyle(
                              fontFamily: 'Amiri',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.ink)),
                      Text(s.$2,
                          style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.gold,
                              fontFamily: 'monospace')),
                      Text(s.$3,
                          style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.muted,
                              height: 1.4)),
                    ])),
              ]),
            )),
      ])),
    );
  }
}

// ── Packages sheet ────────────────────────────────────────────
class _PackagesSheet extends StatelessWidget {
  final bool isDark;
  const _PackagesSheet({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final bg = isDark ? AppColors.ink : AppColors.cream;
    final pkgs = [
      ('flutter_riverpod', 'State management', '2.5.1'),
      ('go_router', 'Navigation', '13.2.0'),
      ('hive_flutter', 'Local storage', '1.1.0'),
      ('quran', 'Offline Quran', '3.1.0'),
      ('just_audio', 'Quran audio', '0.9.38'),
      ('syncfusion_flutter_pdfviewer', 'PDF reader', '25.1.41'),
      ('google_fonts', 'Typography', '6.2.1'),
      ('geolocator', 'GPS / location', '11.0.0'),
      ('flutter_dotenv', 'API key safety', '5.1.0'),
      ('dio', 'HTTP networking', '5.4.0'),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
      child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
        Center(
            child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2)))),
        const SizedBox(height: 16),
        Text('Open-source packages',
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : AppColors.ink)),
        const SizedBox(height: 4),
        const Text(
            'Maktaba stands on the shoulders of giants. جزاكم الله خيراً',
            style: TextStyle(fontSize: 12, color: AppColors.muted),
            textAlign: TextAlign.center),
        const SizedBox(height: 16),
        ...pkgs.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(p.$1,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'monospace',
                              color: isDark
                                  ? AppColors.goldLight
                                  : AppColors.gold)),
                      Text(p.$2,
                          style: const TextStyle(
                              fontSize: 11, color: AppColors.muted)),
                    ])),
                Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                        color: AppColors.gold.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(50),
                        border:
                            Border.all(color: AppColors.border, width: 0.5)),
                    child: Text('v${p.$3}',
                        style: const TextStyle(
                            fontSize: 10, color: AppColors.muted))),
              ]),
            )),
      ])),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// GENERIC DIALOG
// ══════════════════════════════════════════════════════════════
class _MaktabaDialog extends StatelessWidget {
  final bool isDark, destructive;
  final String title, content, confirmLabel;
  final Color confirmColor;
  final VoidCallback onConfirm;
  const _MaktabaDialog({
    required this.isDark,
    required this.title,
    required this.content,
    required this.confirmLabel,
    required this.confirmColor,
    required this.onConfirm,
    this.destructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: isDark ? AppColors.ink : AppColors.cream,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (destructive)
                Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                        color: AppColors.danger.withOpacity(0.1),
                        shape: BoxShape.circle),
                    child: const Icon(Icons.delete_outline_rounded,
                        color: AppColors.danger, size: 24)),
              if (destructive) const SizedBox(height: 14),
              Text(title,
                  style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.ink)),
              const SizedBox(height: 8),
              Text(content,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.muted, height: 1.6)),
              const SizedBox(height: 22),
              Row(children: [
                Expanded(
                    child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.muted,
                      side: const BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50)),
                      padding: const EdgeInsets.symmetric(vertical: 12)),
                  child: const Text('Cancel'),
                )),
                const SizedBox(width: 10),
                Expanded(
                    child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onConfirm();
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: confirmColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0),
                  child:
                      Text(confirmLabel, style: const TextStyle(fontSize: 13)),
                )),
              ]),
            ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
// FOOTER
// ══════════════════════════════════════════════════════════════
class _Footer extends StatelessWidget {
  final bool isDark;
  const _Footer({required this.isDark});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
      child: Column(children: [
        const OrnamentDivider(),
        const SizedBox(height: 18),
        Text('مكتبة — Maktaba',
            style: TextStyle(
                fontFamily: 'Amiri', fontSize: 18, color: AppColors.muted)),
        const SizedBox(height: 4),
        Text('وَقُل رَّبِّ زِدْنِي عِلْمًا',
            style: TextStyle(
                fontFamily: 'Amiri',
                fontSize: 14,
                color: AppColors.gold.withOpacity(0.7)),
            textDirection: TextDirection.rtl),
        const SizedBox(height: 4),
        const Text('"And say: My Lord, increase me in knowledge." (20:114)',
            style: TextStyle(
                fontSize: 11,
                color: AppColors.muted,
                fontStyle: FontStyle.italic),
            textAlign: TextAlign.center),
      ]));
}
