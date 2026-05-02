import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../presentation/providers/quran_provider.dart';
import '../../data/models/surah_model.dart';

class SurahListScreen extends ConsumerStatefulWidget {
  const SurahListScreen({super.key});
  @override ConsumerState<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends ConsumerState<SurahListScreen> {
  String _search = '';
  String _filter = 'all'; // all | meccan | medinan

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(surahListProvider);
    final filtered = all.where((s) {
      final matchSearch = _search.isEmpty ||
          s.nameEnglish.toLowerCase().contains(_search.toLowerCase()) ||
          s.nameArabic.contains(_search) ||
          s.number.toString() == _search;
      final matchFilter = _filter == 'all' ||
          s.revelationType.toLowerCase() == _filter;
      return matchSearch && matchFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('القرآن الكريم'),
        backgroundColor: AppColors.cream,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(children: [
              // Search
              TextField(
                onChanged: (v) => setState(() => _search = v),
                decoration: InputDecoration(
                  hintText: 'Search surah name or number…',
                  prefixIcon: const Icon(Icons.search, color: AppColors.muted, size: 20),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                ),
              ),
              const SizedBox(height: 8),
              // Filter row
              Row(children: [
                _FilterChip(label: 'All',     value: 'all',     selected: _filter, onTap: (v) => setState(() => _filter = v)),
                const SizedBox(width: 8),
                _FilterChip(label: 'Meccan',  value: 'meccan',  selected: _filter, onTap: (v) => setState(() => _filter = v)),
                const SizedBox(width: 8),
                _FilterChip(label: 'Medinan', value: 'medinan', selected: _filter, onTap: (v) => setState(() => _filter = v)),
              ]),
            ]),
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: filtered.length,
        separatorBuilder: (_, __) => const Divider(color: AppColors.border, thickness: 0.5, height: 0),
        itemBuilder: (ctx, i) => _SurahTile(surah: filtered[i]),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label, value, selected;
  final void Function(String) onTap;
  const _FilterChip({required this.label, required this.value, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isSelected = value == selected;
    return GestureDetector(
      onTap: () => onTap(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.gold : Colors.transparent,
          border: Border.all(color: isSelected ? AppColors.gold : AppColors.border, width: 0.5),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(label, style: TextStyle(
          fontSize: 12, fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          color: isSelected ? Colors.white : AppColors.muted)),
      ),
    );
  }
}

class _SurahTile extends StatelessWidget {
  final SurahModel surah;
  const _SurahTile({required this.surah});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      onTap: () => context.go('/quran/${surah.number}'),
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: AppColors.gold.withOpacity(0.1),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Center(child: Text('${surah.number}',
          style: const TextStyle(fontFamily: 'Amiri', fontSize: 14,
            fontWeight: FontWeight.w700, color: AppColors.gold))),
      ),
      title: Text(surah.nameEnglish,
        style: const TextStyle(fontFamily: 'Amiri', fontSize: 16,
          fontWeight: FontWeight.w700, color: AppColors.ink)),
      subtitle: Text('${surah.verseCount} verses • ${surah.revelationType}',
        style: const TextStyle(fontSize: 12, color: AppColors.muted)),
      trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(surah.nameArabic,
          style: const TextStyle(fontFamily: 'Amiri', fontSize: 18, color: AppColors.ink),
          textDirection: TextDirection.rtl),
        Text(surah.nameMeaning,
          style: const TextStyle(fontSize: 10, color: AppColors.muted)),
      ]),
    );
  }
}