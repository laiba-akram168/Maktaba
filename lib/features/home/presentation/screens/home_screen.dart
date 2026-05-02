import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:maktaba/shared/widgets/error_widget.dart';
import 'package:maktaba/shared/widgets/loading_widget.dart';
import 'package:maktaba/shared/widgets/ornament_divider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_names.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../../quran/presentation/providers/quran_provider.dart';
import '../../../hadith/presentation/providers/hadith_provider.dart';
import '../../../library/presentation/providers/library_provider.dart';
import '../../../library/data/models/book_model.dart';
import '../../../prayer_times/presentation/providers/prayer_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dailyAyah = ref.watch(dailyAyahProvider);
    final hadithAsync = ref.watch(randomHadithProvider);
    final library = ref.watch(libraryProvider);
    final reading = ref.watch(currentlyReadingProvider);
    final prayerAsync = ref.watch(prayerTimesProvider);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: CustomScrollView(slivers: [
          // ── App bar ───────────────────────────────────
          SliverAppBar(
            backgroundColor: AppColors.cream,
            floating: true,
            snap: true,
            elevation: 0,
            title:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('مكتبة',
                  style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gold)),
            ]),
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded, color: AppColors.ink),
                onPressed: () => context.go(RouteNames.library),
              ),
              IconButton(
                icon: const Icon(Icons.more_time_rounded, color: AppColors.ink),
                onPressed: () => context.go(RouteNames.prayer),
              ),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
                delegate: SliverChildListDelegate([
              // ── Prayer strip ─────────────────────────
              prayerAsync.when(
                data: (p) => _PrayerStrip(prayerTimes: p),
                loading: () => const SizedBox.shrink(),
                error: (_, __) => const SizedBox.shrink(),
              ),
              const SizedBox(height: 20),

              // ── Daily Ayah ───────────────────────────
              _SectionHeader(
                  title: 'Verse of the day',
                  onTap: () => context.go(RouteNames.quran)),
              const SizedBox(height: 10),
              _AyahCard(ayah: dailyAyah),
              const SizedBox(height: 24),

              // ── Currently reading ────────────────────
              if (reading.isNotEmpty) ...[
                _SectionHeader(
                    title: 'Continue reading',
                    onTap: () => context.go(RouteNames.library)),
                const SizedBox(height: 10),
                ...reading.take(2).map((b) => _ReadingProgressCard(book: b)),
                const SizedBox(height: 24),
              ],

              // ── Stats row ────────────────────────────
              _StatsRow(
                total: library.length,
                read: library.where((b) => b.isRead).length,
                reading: reading.length,
              ),
              const SizedBox(height: 24),

              // ── Hadith of the day ────────────────────
              _SectionHeader(
                  title: 'Hadith of the day',
                  onTap: () => context.go(RouteNames.hadith)),
              const SizedBox(height: 10),
              hadithAsync.when(
                data: (h) => _HadithCard(hadith: h),
                loading: () => const MaktabaLoadingWidget(),
                error: (_, __) =>
                    const MaktabaErrorWidget(message: 'Could not load hadith'),
              ),
              const SizedBox(height: 24),

              // ── Quick actions ────────────────────────
              _SectionHeader(title: 'Explore'),
              const SizedBox(height: 10),
              _QuickActionsGrid(),
              const SizedBox(height: 32),
            ])),
          ),
        ]),
      ),
    );
  }
}

// ── Prayer strip ─────────────────────────────────────────────
class _PrayerStrip extends StatelessWidget {
  final dynamic prayerTimes;
  const _PrayerStrip({required this.prayerTimes});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.ink,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(prayerTimes.hijriDate,
              style: TextStyle(
                  fontSize: 11,
                  color: AppColors.goldLight.withOpacity(0.7),
                  letterSpacing: 0.5)),
          const SizedBox(height: 2),
          Text('Next: ${prayerTimes.nextPrayer}',
              style: TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.goldLight)),
        ]),
        const Spacer(),
        ...['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'].map((name) {
          final time = prayerTimes.allPrayers[name] ?? '--:--';
          final isNext = prayerTimes.nextPrayer == name;
          return Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(children: [
              Text(name.substring(0, 3),
                  style: TextStyle(
                      fontSize: 9,
                      color: isNext
                          ? AppColors.gold
                          : AppColors.muted.withOpacity(0.7))),
              const SizedBox(height: 2),
              Text(time.length > 5 ? time.substring(0, 5) : time,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isNext
                          ? AppColors.gold
                          : Colors.white.withOpacity(0.6))),
            ]),
          );
        }),
      ]),
    );
  }
}

// ── Section header ────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const _SectionHeader({required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(title,
          style: const TextStyle(
              fontFamily: 'Amiri',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.ink)),
      const Spacer(),
      if (onTap != null)
        GestureDetector(
          onTap: onTap,
          child: Text('See all',
              style: TextStyle(fontSize: 12, color: AppColors.gold)),
        ),
    ]);
  }
}

// ── Daily ayah card ───────────────────────────────────────────
class _AyahCard extends StatelessWidget {
  final Map<String, String> ayah;
  const _AyahCard({required this.ayah});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.parchment,
        border: Border.all(color: AppColors.border, width: 0.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: [
        Text(ayah['arabic'] ?? '',
            style: const TextStyle(
                fontFamily: 'Amiri',
                fontSize: 22,
                color: AppColors.ink,
                height: 2.0),
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center),
        const SizedBox(height: 12),
        const OrnamentDivider(),
        const SizedBox(height: 10),
        Text('Surah ${ayah['surah']} • ${ayah['ayahNum']}',
            style: TextStyle(fontSize: 12, color: AppColors.gold)),
      ]),
    );
  }
}

// ── Reading progress card ─────────────────────────────────────
class _ReadingProgressCard extends ConsumerWidget {
  final BookModel book;
  const _ReadingProgressCard({required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => context.go('/book/${book.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.border, width: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(children: [
          _BookSpine(color: book.coverColor ?? '#E8D8B8', size: 48),
          const SizedBox(width: 14),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(book.title,
                    style: const TextStyle(
                        fontFamily: 'Amiri',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink)),
                Text(book.author,
                    style:
                        const TextStyle(fontSize: 12, color: AppColors.muted)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: book.progress,
                    backgroundColor: AppColors.parchDark,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.gold),
                    minHeight: 3,
                  ),
                ),
                const SizedBox(height: 4),
                Row(children: [
                  Text('Page ${book.currentPage}',
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.muted)),
                  const Spacer(),
                  Text('${(book.progress * 100).round()}%',
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.muted)),
                ]),
              ])),
        ]),
      ),
    );
  }
}

// ── Stats row ─────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  final int total, read, reading;
  const _StatsRow(
      {required this.total, required this.read, required this.reading});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      _StatCard(n: total, label: 'Books owned'),
      const SizedBox(width: 10),
      _StatCard(n: read, label: 'Books read'),
      const SizedBox(width: 10),
      _StatCard(n: reading, label: 'In progress'),
    ]);
  }
}

class _StatCard extends StatelessWidget {
  final int n;
  final String label;
  const _StatCard({required this.n, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.parchment,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(children: [
        Text('$n',
            style: const TextStyle(
                fontFamily: 'Amiri',
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.gold)),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(fontSize: 11, color: AppColors.muted),
            textAlign: TextAlign.center),
      ]),
    ));
  }
}

// ── Hadith card ───────────────────────────────────────────────
class _HadithCard extends StatelessWidget {
  final dynamic hadith;
  const _HadithCard({required this.hadith});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.border, width: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.sage.withOpacity(0.1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(hadith.bookName,
                style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.sage,
                    fontWeight: FontWeight.w500)),
          ),
          if (hadith.grade != null) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Text(hadith.grade!,
                  style: const TextStyle(fontSize: 11, color: AppColors.gold)),
            ),
          ],
        ]),
        const SizedBox(height: 12),
        if (hadith.arabic.isNotEmpty) ...[
          Text(hadith.arabic,
              style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 16,
                  color: AppColors.ink,
                  height: 2.0),
              textDirection: TextDirection.rtl),
          const SizedBox(height: 10),
          const Divider(color: AppColors.border, thickness: 0.5),
          const SizedBox(height: 10),
        ],
        Text(hadith.english,
            style: const TextStyle(
                fontSize: 13, color: AppColors.ink, height: 1.65)),
      ]),
    );
  }
}

// ── Quick actions grid ────────────────────────────────────────
class _QuickActionsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action(
          icon: Icons.menu_book_rounded,
          label: 'Quran',
          route: RouteNames.quran,
          color: AppColors.sage),
      _Action(
          icon: Icons.auto_stories,
          label: 'Hadith',
          route: RouteNames.hadith,
          color: AppColors.gold),
      _Action(
          icon: Icons.local_library,
          label: 'Library',
          route: RouteNames.library,
          color: AppColors.rust),
      _Action(
          icon: Icons.access_time,
          label: 'Prayer times',
          route: RouteNames.prayer,
          color: AppColors.ink),
      _Action(
          icon: Icons.mood,
          label: 'Mood match',
          route: RouteNames.mood,
          color: AppColors.goldDim),
      _Action(
          icon: Icons.swap_horiz,
          label: 'Loan tracker',
          route: RouteNames.loans,
          color: AppColors.sage),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.1,
      children: actions
          .map((a) => GestureDetector(
                onTap: () => context.go(a.route),
                child: Container(
                  decoration: BoxDecoration(
                    color: a.color.withOpacity(0.08),
                    border:
                        Border.all(color: a.color.withOpacity(0.2), width: 0.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(a.icon, color: a.color, size: 26),
                        const SizedBox(height: 6),
                        Text(a.label,
                            style: TextStyle(
                                fontSize: 11,
                                color: a.color,
                                fontWeight: FontWeight.w500),
                            textAlign: TextAlign.center),
                      ]),
                ),
              ))
          .toList(),
    );
  }
}

class _Action {
  final IconData icon;
  final String label, route;
  final Color color;
  const _Action(
      {required this.icon,
      required this.label,
      required this.route,
      required this.color});
}

// ── Book spine widget (shared) ────────────────────────────────
class _BookSpine extends StatelessWidget {
  final String color;
  final double size;
  const _BookSpine({required this.color, this.size = 60});

  Color _parse(String hex) {
    final c = hex.replaceAll('#', '');
    return Color(int.parse('FF$c', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size * 0.55,
      height: size,
      decoration: BoxDecoration(
        color: _parse(color),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black.withOpacity(0.06), width: 0.5),
      ),
    );
  }
}
